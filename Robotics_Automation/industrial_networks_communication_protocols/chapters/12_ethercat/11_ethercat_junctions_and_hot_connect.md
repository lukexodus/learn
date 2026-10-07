## EtherCAT Junctions and Hot Connect


EtherCAT natively forms a logical ring on a physical line, but real machines need branches, spurs, and modules that can be attached or removed while the network runs. Two related capabilities address this: **junctions** (branching topology using slaves with three or more ports) and **Hot Connect** (dynamic attachment and detachment of slave groups during operation). Both rely on the EtherCAT Slave Controller (ESC) port and loop control logic rather than on switches, so the deterministic "processing on the fly" behavior is preserved. The normative behavior is in ETG.1000, with Hot Connect requirements in ETG.1020 and the master requirements in ETG.1500; ESC register behavior is defined in the ESC hardware data sheets. Details below should be verified against those documents and the vendor documentation.

### Terminology Refresher

- **ESC (EtherCAT Slave Controller)**: Hardware that processes EtherCAT frames on the fly. ESCs have up to four ports (0 to 3).
- **Logical ring**: The path a frame takes through all slaves and back to the master. Even in a branching topology, the frame visits every branch and returns.
- **Loopback (loop control)**: At an open or unconnected port, the ESC internally returns the frame so that the ring closes.
- **Working Counter (WKC)**: A per-datagram counter incremented by slaves that successfully process the datagram. The master compares it with an expected value.
- **Master (MainDevice) / Slave (SubDevice)**: Terms used interchangeably with older names in the literature.

### Junction Topologies

#### Why Junctions

**Key Points**

- A **line** topology is simplest, but long lines can be inconvenient for machine layouts with multiple axes, cabinets, or modules.
- A **junction** is any slave with three or more ports. The frame is forwarded into each connected branch in turn and returns before continuing.
- No Ethernet switch is required. Branching happens **inside the ESC**, so latency stays small and deterministic.
- The topology is physically a tree or star, but logically it remains one ring with a single frame path.

#### ESC Port Processing Order

An ESC with up to four ports processes and forwards frames in a fixed internal order. In ET1100-class ESCs the order is commonly:

$$\text{Port } 0 \rightarrow \text{Port } 3 \rightarrow \text{Port } 1 \rightarrow \text{Port } 2 \rightarrow \text{(back to Port } 0\text{)}$$

Port 0 is the **upstream** port (toward the master). A frame entering at port 0 is processed by the ESC, then sent out of the next connected port in the sequence. When it returns from that branch, it is forwarded to the following connected port, and finally out of port 0 back toward the master. Ports with no link are skipped by the loop control (the frame is returned internally). [Inference: the exact order and internal delays differ between ESC families; use the data sheet of the specific ESC.]

```mermaid
flowchart TD
    M[Master] -->|Port 0 in| J[Junction slave, ports 0/3/1/2]
    J -->|Port 3| B1[Branch A: slave A1 - A2]
    B1 -->|returns to Port 3| J
    J -->|Port 1| B2[Branch B: slave B1]
    B2 -->|returns to Port 1| J
    J -->|Port 2 open, internal loopback| J
    J -->|Port 0 out| M
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" font-family="sans-serif" font-size="12">
<title>EtherCAT Junction Topology (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-weight="bold">Junction with Two Branches (svg_diagram)</text>
<rect x="20" y="120" width="90" height="50" fill="#dbeafe" stroke="#1e40af" />
<text x="65" y="150" text-anchor="middle">Master</text>
<rect x="180" y="110" width="110" height="70" fill="#fef9c3" stroke="#854d0e" />
<text x="235" y="140" text-anchor="middle">Junction</text>
<text x="235" y="158" text-anchor="middle">(ESC, 4 ports)</text>
<rect x="380" y="50" width="70" height="40" fill="#dcfce7" stroke="#166534" />
<text x="415" y="75" text-anchor="middle">A1</text>
<rect x="500" y="50" width="70" height="40" fill="#dcfce7" stroke="#166534" />
<text x="535" y="75" text-anchor="middle">A2</text>
<rect x="380" y="200" width="70" height="40" fill="#fce7f3" stroke="#9d174d" />
<text x="415" y="225" text-anchor="middle">B1</text>
<rect x="500" y="200" width="70" height="40" fill="#fce7f3" stroke="#9d174d" />
<text x="535" y="225" text-anchor="middle">B2</text>
<line x1="110" y1="145" x2="180" y2="145" stroke="#111" stroke-width="2" />
<text x="145" y="138" text-anchor="middle">P0</text>
<line x1="290" y1="125" x2="380" y2="70" stroke="#111" stroke-width="2" />
<text x="320" y="90" text-anchor="middle">P3</text>
<line x1="450" y1="70" x2="500" y2="70" stroke="#111" stroke-width="2" />
<line x1="290" y1="165" x2="380" y2="220" stroke="#111" stroke-width="2" />
<text x="320" y="205" text-anchor="middle">P1</text>
<line x1="450" y1="220" x2="500" y2="220" stroke="#111" stroke-width="2" />
<text x="380" y="285" text-anchor="middle" fill="#444">The frame visits branch A, returns, visits branch B, returns, and exits at P0</text>
<text x="380" y="303" text-anchor="middle" fill="#444">Each branch end loops the frame back automatically</text>
</svg>

#### Physical Forms of Junctions

| Junction type | Description |
| --- | --- |
| **Dedicated junction module** | A slave with three or four Ethernet ports and little or no I/O, used purely for branching (for example, a 3-port or 4-port EtherCAT junction) |
| **Multi-port I/O or drive slave** | Any device with three or four ESC ports can act as a junction while also providing I/O or motion functions |
| **Bus coupler with E-Bus** | A coupler exposing an internal E-Bus (LVDS) segment plus one or more Ethernet ports; the internal backplane is a line, but the coupler may add an outgoing Ethernet branch |
| **Media converter or fiber junction** | Converts between copper and fiber, enabling long or isolated branches (each conversion adds fixed latency) [Unverified: latency values are device-specific] |

#### Latency Effects of Branching

Frame latency is the sum of forwarding delays over the whole logical path. A frame traverses every slave **twice** in a line (outbound and return through the ESC's loopback), and a branch adds its own outbound and return traversals:

$$T_{loop} \approx T_{frame} + \sum_{i=1}^{N}\left(T_{fwd,i}^{out} + T_{fwd,i}^{ret}\right) + \sum_{j=1}^{M} 2\,\frac{L_j}{v}$$

where $T_{fwd}$ is the per-slave forwarding delay, $L_j$ the length of cable segment $j$, $M$ the number of segments, and $v$ the signal propagation speed. A commonly used approximation is $v \approx 2\times10^{8}$ m/s, which corresponds to about 5 ns per meter [Inference: exact figures depend on the cable type].

**Example**

A network with 20 slaves, each with a combined out-and-return forwarding delay of roughly 1 µs, and 200 m of total cable:

$$T_{fwd,total} \approx 20 \times 1\ \mu s = 20\ \mu s, \qquad T_{cable} \approx 2 \times 200\ \text{m} \times 5\ \text{ns/m} = 2\ \mu s$$

The branching itself adds no switch latency; only the extra slaves and cable length count [Unverified: per-slave delays depend on ESC and PHY type].

#### Junctions and the Working Counter

Branching does not change how the WKC works. Each slave still increments the WKC once per datagram according to the command rules, no matter which branch it sits on. The expected WKC therefore depends on the **number and type of slaves**, not on the topology shape:

$$WKC_{expected} = \sum_{i=1}^{N} inc_i$$

If a branch is disconnected, the frame is looped back at the junction's open port, and the WKC falls short by the contribution of the missing slaves. This drop is how the master detects the loss of a branch.

#### Junctions and Distributed Clocks

DC propagation delay measurement must account for the frame path through branches. The master reads the receive-time latches on each port (0x0900 to 0x090C) and uses **topology-aware algorithms** to compute per-segment delays, including the internal port order of each junction ESC. Delays and offsets are then written to the System Time Delay (0x0928) and System Time Offset (0x0920) registers. A branch's slaves receive system time through the same ARMW/FRMW drift compensation datagram as the rest of the network.

**Key Points**

- Masters need to know which port of each slave connects to which neighbor; this is derived from the DL Status register (0x0110) and from the receive timestamps.
- Long branches increase the propagation delay for slaves in that branch but are compensated automatically.
- Errors in a delay calculation (for example, due to PHY-specific latency) directly reduce synchronization accuracy.

#### Redundancy and Junctions

Cable redundancy protects the **main line** ring only. Slaves in a branch hang off the ring as spurs: a break inside a branch isolates the part of the branch beyond the break, and the branch is not protected by the second master port. Only devices in the main ring benefit from the seamless failover.

### Hot Connect

#### Purpose

Hot Connect lets **groups of slaves be connected or disconnected while the network operates**, without stopping communication with the remaining slaves. Typical uses:

- **Tool changers** on robots, where different end-of-arm tools carry their own EtherCAT slaves.
- **Modular machines** where optional modules are added or removed (for example, format-change parts).
- **Test and maintenance ports** where a service laptop or test rig is attached.
- **Removable cassettes, pallets, or carriers** carrying I/O.

**Key Points**

- A Hot Connect group is a set of slaves that appear and disappear **together**, usually at the end of a line or on a branch.
- The remaining network continues to run in Operational state with valid process data. The master simply expects **fewer or more slaves** depending on whether the group is present.
- Hot Connect does not require special slave hardware; it depends on ESC loopback behavior and on master-side handling.
- The exact set of supported scenarios depends on the master; consult the master vendor documentation.

#### Key Design Concepts

| Concept | Description |
| --- | --- |
| **Hot Connect group** | A defined set of slaves that can be absent or present. Membership is described in the configuration (ENI) so the master knows which slaves are optional |
| **Group identification** | Each group is identified by the identity of a **first slave** in the group, or by a configured identification value. The master matches a newly appeared slave against this identity |
| **Addressing** | Hot Connect groups need **station (configured) addressing**, because auto-increment (position) addressing depends on physical order and would shift when a group appears |
| **Process image handling** | The group's process data is placed in **separate datagrams** (or a logical address range), so absent slaves do not corrupt the working counter of the mandatory part of the network |
| **Working counter handling** | The master uses **different expected WKC values** for the group's datagrams depending on whether the group is present |

#### Why Separate Datagrams

If a group's data were mixed into one datagram with mandatory slaves, a missing group would reduce that datagram's WKC and make the master think a mandatory slave failed. To avoid this, the configuration places the optional group's process data in **its own datagram(s)**. The master monitors the mandatory datagram against its fixed expected WKC, and monitors the group datagram against either "present" or "absent" expectations.

$$WKC_{group}^{expected} = \begin{cases} \sum_{i \in G} inc_i & \text{group present} \\ 0 & \text{group absent} \end{cases}$$

where $G$ is the set of slaves in the group.

#### Topology Requirements

- The group should be located so that its removal leaves the rest of the network as a valid ring. Typically it is placed **at the end of a line** or at a **branch**.
- A group in the **middle of a line** would split the network when removed, so it must be attached through a junction (so the main line continues) or the design must accept that slaves beyond it are lost too.
- The junction slave to which the group attaches must remain permanently present and powered, since it provides the loopback when the group is removed.
- Cabling connectors must tolerate hot plugging mechanically and electrically (for example, purpose-built tool-changer connectors), and the ESC ports need proper handling of link-up and link-down events.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 290" width="760" height="290" font-family="sans-serif" font-size="12">
<title>Hot Connect Group Topology (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-weight="bold">Hot Connect Group on a Branch (svg_diagram)</text>
<rect x="20" y="110" width="90" height="50" fill="#dbeafe" stroke="#1e40af" />
<text x="65" y="140" text-anchor="middle">Master</text>
<rect x="160" y="110" width="80" height="50" fill="#dcfce7" stroke="#166534" />
<text x="200" y="140" text-anchor="middle">Slave 1</text>
<rect x="290" y="105" width="100" height="60" fill="#fef9c3" stroke="#854d0e" />
<text x="340" y="132" text-anchor="middle">Junction</text>
<text x="340" y="148" text-anchor="middle">(always present)</text>
<rect x="440" y="110" width="80" height="50" fill="#dcfce7" stroke="#166534" />
<text x="480" y="140" text-anchor="middle">Slave 3</text>
<rect x="470" y="190" width="240" height="70" fill="none" stroke="#b91c1c" stroke-dasharray="6,4" />
<text x="590" y="208" text-anchor="middle" fill="#b91c1c">Hot Connect group</text>
<rect x="490" y="218" width="80" height="35" fill="#fce7f3" stroke="#9d174d" />
<text x="530" y="240" text-anchor="middle">H1</text>
<rect x="600" y="218" width="80" height="35" fill="#fce7f3" stroke="#9d174d" />
<text x="640" y="240" text-anchor="middle">H2</text>
<line x1="110" y1="135" x2="160" y2="135" stroke="#111" stroke-width="2" />
<line x1="240" y1="135" x2="290" y2="135" stroke="#111" stroke-width="2" />
<line x1="390" y1="135" x2="440" y2="135" stroke="#111" stroke-width="2" />
<line x1="370" y1="165" x2="490" y2="235" stroke="#b91c1c" stroke-width="2" stroke-dasharray="6,4" />
<line x1="570" y1="235" x2="600" y2="235" stroke="#b91c1c" stroke-width="2" />
<text x="380" y="280" text-anchor="middle" fill="#444">Dashed red path may be plugged or unplugged while the main line keeps running</text>
</svg>

#### Master Handling Sequence

**On group disconnect**

1. The junction ESC detects link loss on the branch port (DL Status 0x0110 shows no link) and **closes the loop internally**, so the main frame path continues unaffected.
2. The group's datagram(s) return with WKC 0 (or reduced). The master compares against its "group absent" expectation, or detects the change and raises a diagnostic.
3. The master marks the group's slaves as **absent** and stops treating their inputs as valid. The application is notified.

**On group connect**

1. The junction ESC detects link-up on the branch port and **opens the loop path** toward the group.
2. Newly connected slaves power up and start in the **Init** state, with default ESC register settings (no station address assigned).
3. The master detects the appearance, typically by checking the port status or by polling the group's first slave with **auto-increment or broadcast reads** at a known position, or by an event from the DL Status change.
4. The master **assigns station addresses**, reads identity (SII) and compares it with the configured group identity.
5. The master runs the normal startup: mailbox setup, CoE startup commands, PDO mapping, SyncManager and FMMU configuration, DC delay and offset calculation for the new slaves, then the transitions Pre-Op, Safe-Op, and Op.
6. The group's datagram(s) are enabled and the expected WKC changes to the "present" value.

```mermaid
sequenceDiagram
    participant G as Hot Connect group
    participant J as Junction slave
    participant M as Master
    G->>J: cable plugged (link up)
    J->>M: DL Status change / group datagram WKC changes
    M->>G: Assign station addresses (Init state)
    M->>G: Read identity, verify against configuration
    M->>G: Configure mailbox, PDOs, SM, FMMU, DC
    M->>G: Request Pre-Op, Safe-Op, Op
    M->>M: Switch group WKC expectation to "present"
```

**Key Points**

- The startup of the group runs **concurrently with cyclic operation** of the rest of the network. The master's cyclic task must not be blocked by group configuration; mailbox traffic and state transitions are done in a lower-priority context.
- Until the group reaches Op, its outputs remain in the safe state and its inputs are flagged invalid to the application.
- Distributed Clocks for the group must converge (drift compensation) before the group enters a DC-synchronous mode.

#### Addressing Considerations

| Addressing mode | Behavior with Hot Connect |
| --- | --- |
| **Auto-increment (position)** | Depends on physical order, so slaves beyond a group would change position when the group appears or disappears. Used only for the initial scan and for locating the first group member |
| **Configured station address** | Stable across topology changes. Used for all operation of slaves after the initial scan, including group members once addresses are assigned |
| **Logical addressing (FMMU)** | Process data of the mandatory part stays unchanged; the group's logical range is separate |

Because a new slave has no station address, the master locates group members via the **position of the slave next to the junction port** or via broadcast writes that address only unconfigured slaves. Implementation details differ between masters.

#### ENI and Configuration Support

The ENI file (generated by the configuration tool) can describe Hot Connect groups, including:

- The **group identifier** (the identity or a configured alias of the first slave).
- The list of slaves and their startup commands per group.
- The **separate cyclic commands** (datagrams) for the group with their own expected WKC.

Configuration tools mark slaves as "optional" or assign them to a group, and the tool then generates the separate datagrams. The exact element names and semantics are defined in ETG.2100 (EtherCAT Network Information) [Unverified: verify the ENI specification number and element details for your tool version].

**Alias addresses**

Many slaves offer a **configured station alias** stored in the SII EEPROM (set by DIP switches, rotary switches, or programming). The alias can be used to identify a group member independent of position, which is useful when several identical groups (for example, several identical tools) could be attached in different orders.

### Combining Junctions, Hot Connect, and Redundancy

| Combination | Notes |
| --- | --- |
| Junction + Hot Connect | The standard pattern: the group attaches to a junction port so the main line remains closed when the group is absent |
| Hot Connect + cable redundancy | The group must be on a branch or at the ring's edge so that plugging and unplugging does not break the ring; a group inside the ring behaves like a cable break and is handled as a redundancy event instead |
| Hot Connect + Distributed Clocks | Group slaves must be added to the delay and offset calculation and must converge before SYNC0 generation; some masters run hot-connected devices in free-run or SM-synchronous mode |
| Hot Connect + Safety over EtherCAT | Safety connections to a group are established after the group reaches Op; the FSoE connection state machine handles connect and disconnect with its own timeout and reset behavior |

### Master Code Sketch

The following sketch is master-neutral pseudo-code illustrating group monitoring. It is illustrative only; real APIs differ by stack.

```c
/* Illustrative pseudo-code, not a real API */
typedef enum { GRP_ABSENT, GRP_STARTING, GRP_PRESENT } grp_state_t;

typedef struct {
    grp_state_t state;
    uint16_t    wkc_present;   /* expected WKC when group is present */
    uint16_t    first_alias;   /* identity or alias of first slave */
} hc_group_t;

void hotconnect_task(hc_group_t *g, uint16_t wkc_group_datagram)
{
    switch (g->state) {
    case GRP_ABSENT:
        if (group_link_detected(g)) {          /* DL Status of junction port */
            assign_station_addresses(g);
            if (identity_matches(g)) {
                start_group_configuration(g);  /* low-priority context */
                g->state = GRP_STARTING;
            }
        }
        break;

    case GRP_STARTING:
        if (group_reached_op(g)) {
            enable_group_datagram(g);
            g->state = GRP_PRESENT;
        } else if (!group_link_detected(g)) {
            g->state = GRP_ABSENT;
        }
        break;

    case GRP_PRESENT:
        if (wkc_group_datagram != g->wkc_present || !group_link_detected(g)) {
            disable_group_datagram(g);
            mark_group_inputs_invalid(g);
            g->state = GRP_ABSENT;
        }
        break;
    }
}
```

**Output** (illustrative)

```text
t=12.410 s: link up on junction port 1 -> group "ToolA" detected
t=12.412 s: station addresses assigned (0x1010, 0x1011)
t=12.780 s: group reached Op, WKC expectation = 3
t=95.204 s: link down on junction port 1 -> group "ToolA" absent
```

### Diagnostics

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Main network reports WKC error when tool is removed | Group data shares a datagram with mandatory slaves | Move group data to separate datagrams; verify ENI group definition |
| Group never starts after plugging in | Identity mismatch, missing station address, or port not detected | Read DL Status (0x0110) on the junction; read SII identity of the first group slave |
| Group starts but drops out repeatedly | Marginal contact, EMI, or connector bounce | Check RX error, invalid frame, and lost-link counters (around 0x0300 to 0x0310) on both sides |
| Main line stops when group is unplugged | Group placed inside the line, not on a branch or end | Re-route via a junction; verify topology |
| Slaves after junction shift position after group change | Master used auto-increment addressing during operation | Use configured station addresses |
| DC sync errors after hot connect | New slaves not yet converged or delays not re-measured | Check 0x092C; delay SYNC0 activation until converged |
| Wrong group recognized | Two identical groups with the same identity | Use aliases or unique group identification |

Useful ESC registers include DL Status (0x0110) for link state per port, DL Control (0x0100) for loop control, and the error counters near 0x0300. Wireshark (filter `ecat`) shows the group datagram WKC changing when the group appears or disappears.

### Design Considerations

**Key Points**

- Attach Hot Connect groups through a **junction port** so the main line stays closed when the group is removed.
- Keep the junction slave **permanently powered**; its loopback is what preserves the rest of the ring.
- Place the group's process data in **separate datagrams** with their own WKC expectation.
- Use **station addressing** during operation and an **alias or unique identity** for group recognition, especially when several identical groups exist.
- Run group startup in a **lower-priority context** than the cyclic task.
- Choose **hot-plug-rated connectors** and provide mechanical guidance; test for contact bounce during insertion and removal.
- Define the **safe output behavior** of the group while absent and while starting.
- Decide whether the group runs **DC-synchronous** or free-run, and account for the convergence time on connect.
- Keep branch depth and cable length reasonable, and remember that **branches are not covered by cable redundancy**.
- Validate the design by repeated plug and unplug cycles during full-load operation and by monitoring the main network's WKC and jitter.
- Support for Hot Connect features, group counts, detection method, and timing varies by master and slave; consult the vendor documentation.

### Common Pitfalls

- **Mixing group and mandatory slaves in one datagram**: A missing group causes false WKC alarms on mandatory devices.
- **Using auto-increment addressing at runtime**: Positions shift when the group changes.
- **Placing the group mid-line without a junction**: Removing it cuts off downstream slaves.
- **Powering the junction from the removable side**: The loopback disappears with the group.
- **Ignoring the Init-state default of new slaves**: They have no station address or configuration until the master provides them.
- **Blocking the cyclic task during group startup**: Long mailbox or state-transition operations cause missed cycles.
- **Assuming instant recognition**: Detection depends on polling rate or DL Status handling, so the application must tolerate a delay between plugging and the group becoming valid.
- **Not validating identity**: Plugging the wrong tool onto the port leads to a wrong process image or unsafe outputs.
- **Forgetting safety implications**: Outputs of a newly connected group must remain in a safe state until the application explicitly enables them.
- **Expecting redundancy on branches**: A break inside a branch is not covered by the ring.

### Conclusion

Junctions extend EtherCAT beyond a simple line by letting slaves with three or four ports branch the network into a tree or star, without switches and while keeping one logical ring and deterministic timing. Hot Connect builds on the same ESC loopback mechanism to let defined groups of slaves appear and disappear during operation: the group is described in the configuration with its own datagrams and working counter expectations, addressed through configured station addresses or aliases, and started concurrently with cyclic operation of the rest of the network. A robust design attaches groups through always-powered junction ports, separates group data from mandatory data, validates group identity, keeps outputs safe while a group is absent or starting, and accounts for interactions with Distributed Clocks, cable redundancy, and safety functions.

**Related Topics**

- ESC Port Processing Order and Loop Control
- DL Status and Error Counter Registers
- ENI Files and Hot Connect Group Definitions
- Station Alias Addresses and SII Configuration
- Distributed Clocks in Branching Topologies
- Cable Redundancy and Ring Behavior
- Working Counter Design for Optional Slaves
- Tool Changer Integration with EtherCAT
- Safety over EtherCAT (FSoE) Connection Handling
- E-Bus and Modular Coupler Topologies