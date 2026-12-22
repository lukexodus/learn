## Network Documentation and Addressing Plans


### Learning Path and Prerequisites

A network that works today but is not documented becomes a liability the first time a device fails, a technician changes, or a PLC must be replaced at 3 a.m. Six ideas are needed first, because each one explains a part of how documentation and addressing plans are built.

**Prerequisite 1: What an IP address is.** An IPv4 address is a 32-bit number written as four decimal bytes, such as `192.168.10.25`. It identifies a device's network interface so that other devices can send data to it. Think of it like a street address: without it, mail (data) cannot be delivered.

**Prerequisite 2: Subnets and masks.** A **subnet** is a group of addresses that share the same leading bits and can talk to each other directly, without a router. A **subnet mask** says how many leading bits are the "network part." For `192.168.10.25/24`, the first 24 bits (`192.168.10`) are the network and the last 8 bits are the host.

$$N_{hosts} = 2^{h} - 2$$

where $h$ is the number of host bits. The subtraction removes the **network address** (all host bits 0) and the **broadcast address** (all host bits 1). For a `/24`, $h = 8$ and $N_{hosts} = 254$.

**Prerequisite 3: MAC addresses.** A **MAC address** is a 48-bit hardware identifier burned into an Ethernet interface, written like `00:1D:9C:12:34:56`. It identifies the device on its local segment, while an IP address identifies it on the wider network. A MAC address normally stays with the hardware, whereas an IP address is assigned by an engineer or a server.

**Prerequisite 4: VLANs.** A **Virtual LAN (VLAN)** splits one physical switch into several logically separate networks, each identified by a number from 1 to 4094. Devices in different VLANs cannot talk to each other except through a router or a layer-3 switch. A VLAN is like separate rooms inside one building.

**Prerequisite 5: Static versus dynamic addressing.** A **static** address is typed into the device by hand and stays the same. A **dynamic** address is leased automatically from a server using DHCP and may change. Industrial controllers usually use static addresses (or reserved leases), because other devices rely on them.

**Prerequisite 6: The layered view of a plant network.** Industrial networks are commonly drawn in zones, such as a plant-floor control zone and an enterprise zone, with a controlled boundary between them. The Purdue model and the ISA/IEC 62443 zone-and-conduit concept are two widely used references.

**We need prerequisite 2 first** because addressing plans are mostly the work of dividing an address range into subnets of the right size. **We need prerequisite 6 first** because documentation and addressing both follow the zone structure of the plant.

**Checkpoint 1.** Answer before moving on:

1. How many usable host addresses are in a `/26` subnet?
2. What is the difference between a MAC address and an IP address?
3. Why do PLCs usually use static addresses?

*Answers:* (1) A `/26` has 6 host bits, so $2^6 - 2 = 62$ usable addresses. (2) A MAC address identifies the hardware interface on a local segment and normally does not change. An IP address identifies the interface on the wider network and is assigned by an engineer or a server. (3) Other devices (HMIs, SCADA, other PLCs) are configured with the PLC's address, so a changing address would break those connections.

### Why Documentation and Addressing Plans Matter

**Key Points**

- **Faster troubleshooting.** A current diagram and address list lets a technician find a device and its switch port in minutes instead of hours.
- **Safer changes.** Knowing what connects to what shows the effect of a change before it is made.
- **Fewer address conflicts.** A duplicate IP address on a control network can drop a PLC connection or cause erratic I/O behavior.
- **Security.** An accurate asset and network inventory is a prerequisite for segmentation, monitoring, and patching. IEC 62443 and NIST SP 800-82 both treat asset inventory and network diagrams as foundational. [Unverified] Confirm the specific clause numbers and current editions before citing them in a deliverable.
- **Continuity.** Staff change, vendors leave, and systems outlive the people who built them. Documentation is the only way knowledge survives.
- **Compliance and audit.** Many regulated and critical-infrastructure sites must produce network diagrams and asset lists on request.

**Concrete example.** A conveyor stops. The HMI shows "Drive 14 communication fault." Without documentation, a technician must trace cables through trays. With a current plan, the technician looks up Drive 14 and finds `10.20.30.114`, VLAN 30, switch `SW-L2-03`, port `Gi1/0/14`, in panel `CP-07`. The fault is traced to a loose patch cable in minutes.

### Documentation Set Overview

A complete documentation set contains several related documents, each answering a different question.

| Document | Question It Answers | Typical Owner |
| --- | --- | --- |
| Network architecture diagram (logical) | How are zones, VLANs, and subnets organized? | Network or controls engineer |
| Physical topology diagram | Which device connects to which switch, in which cabinet? | Controls engineer or electrician |
| IP address plan (IPAM list) | Which address belongs to which device? | Network engineer |
| VLAN plan | Which VLAN carries which traffic? | Network engineer |
| Asset inventory | What equipment exists, and what firmware does it run? | Controls and IT/OT staff |
| Cable and patch panel schedule | Which cable runs between which two ports? | Electrical or network installer |
| Switch port map | What is plugged into each port? | Network engineer |
| Device configuration backups | How is each device configured? | Controls and network engineers |
| Firewall rule and conduit matrix | Which traffic is allowed between zones? | Network and security engineers |
| Standards and naming document | What are the rules for names, addresses, and labels? | Engineering lead |
| Change log and revision history | What changed, when, by whom, and why? | All engineers |
| Operating procedures and runbooks | How do I restore, replace, or troubleshoot a device? | Maintenance and engineering |

### Logical and Physical Diagrams

**Refresher:** a **logical diagram** shows how devices are grouped and how data flows (subnets, VLANs, zones, routing). A **physical diagram** shows real locations and cabling (cabinets, switches, ports, cable runs). Both are needed, because the same logical network can be wired in many different physical ways.

#### Logical Diagram Content

Show these elements:

- **Zones** (for example Enterprise, DMZ, Supervisory, Control, Field)
- **Subnets and VLANs** with their IDs and CIDR ranges
- **Routers, layer-3 switches, and firewalls**, with the gateway address for each subnet
- **Key servers** (SCADA, historian, domain controller, jump host, time server)
- **Data flow arrows** for important conversations, such as PLC to SCADA
- **External connections** (remote access, vendor VPNs, cloud links)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 480" width="820" height="480" role="img">
<title>Logical Network Diagram Example (svg_diagram)</title>
<rect width="820" height="480" fill="#ffffff" />
<text x="410" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Logical Network Diagram Example (svg_diagram)</text>
<rect x="30" y="45" width="760" height="70" fill="#f3e3f3" stroke="#334455" />
<text x="45" y="65" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Enterprise zone (IT)</text>
<text x="45" y="85" font-family="sans-serif" font-size="11" fill="#111111">VLAN 10, 10.10.0.0/24 (office, ERP, e-mail)</text>
<rect x="30" y="135" width="760" height="60" fill="#fdf0d5" stroke="#334455" />
<text x="45" y="155" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Industrial DMZ</text>
<text x="45" y="175" font-family="sans-serif" font-size="11" fill="#111111">VLAN 20, 10.20.0.0/24 (historian mirror, patch server, jump host)</text>
<rect x="330" y="215" width="160" height="40" fill="#f8d7d7" stroke="#334455" />
<text x="410" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Firewall pair (zone boundary)</text>
<rect x="30" y="275" width="760" height="180" fill="#dbe9f9" stroke="#334455" />
<text x="45" y="295" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Operations (OT) zone</text>
<rect x="50" y="310" width="200" height="60" fill="#e9f5e1" stroke="#334455" />
<text x="150" y="332" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Supervisory VLAN 30</text>
<text x="150" y="350" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">10.30.0.0/24 (SCADA, HMI)</text>
<rect x="310" y="310" width="200" height="60" fill="#e9f5e1" stroke="#334455" />
<text x="410" y="332" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Control VLAN 40</text>
<text x="410" y="350" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">10.40.0.0/24 (PLCs)</text>
<rect x="570" y="310" width="200" height="60" fill="#e9f5e1" stroke="#334455" />
<text x="670" y="332" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Field I/O VLAN 50</text>
<text x="670" y="350" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">10.50.0.0/24 (drives, remote I/O)</text>
<rect x="310" y="390" width="200" height="50" fill="#e9f5e1" stroke="#334455" />
<text x="410" y="412" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Management VLAN 99</text>
<text x="410" y="428" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">10.99.0.0/24 (switch management)</text>
<line x1="410" y1="115" x2="410" y2="135" stroke="#222222" stroke-width="2" />
<line x1="410" y1="195" x2="410" y2="215" stroke="#222222" stroke-width="2" />
<line x1="410" y1="255" x2="410" y2="275" stroke="#222222" stroke-width="2" />
<text x="560" y="240" font-family="sans-serif" font-size="11" fill="#111111">Only listed conduits are permitted.</text>
<text x="560" y="256" font-family="sans-serif" font-size="11" fill="#111111">Everything else is denied.</text>
</svg>

#### Physical Diagram Content

Show these elements:

- **Buildings, rooms, and cabinets** with their identifiers
- **Switches** with model, name, and uplinks
- **Cable runs** between cabinets (media type, length, and cable ID)
- **End devices** grouped by cabinet or machine
- **Power and UPS feeds** for network gear, where relevant
- **Fiber paths and ring topologies**, with the blocked port marked where a ring protocol is used

#### Diagram Standards

- **One purpose per diagram.** A diagram trying to show everything shows nothing clearly. Use a top-level overview plus detailed sheets per area.
- **Consistent symbols and a legend.** Use one icon per device class, and include a legend on every sheet.
- **Version, date, and author** in the title block of every sheet.
- **Store editable sources** (the original drawing file) and a PDF export together.
- **Use a diagramming tool that can be version controlled** or exported to text. [Inference] Text-based or structured sources are easier to diff and review than binary drawing files, but the best choice depends on the team's tools.

### The IP Addressing Plan

**Refresher:** an **addressing plan** is a deliberate allocation of address ranges to zones, VLANs, and device types, so that anyone can tell what a device is from its address.

#### Step 1: Choose the Address Space

Industrial networks normally use **private IPv4 ranges** defined in RFC 1918:

| Range | CIDR | Addresses |
| --- | --- | --- |
| `10.0.0.0` to `10.255.255.255` | `10.0.0.0/8` | 16,777,216 |
| `172.16.0.0` to `172.31.255.255` | `172.16.0.0/12` | 1,048,576 |
| `192.168.0.0` to `192.168.255.255` | `192.168.0.0/16` | 65,536 |

**Guidelines for choosing**

- **Avoid overlap with other networks** that will ever connect: corporate IT, vendor networks, partner sites, and VPN pools. Overlapping ranges force NAT or renumbering later.
- **Do not use the factory default of devices as a plan.** Many devices ship with addresses in `192.168.0.x` or `192.168.1.x`. Using these ranges for the plant causes conflicts when a new device is connected before it is readdressed.
- **Leave room for growth.** Allocate larger blocks than today's count, because renumbering a running plant is expensive.
- **Coordinate with IT.** Request an allocation from the enterprise address management system instead of choosing independently.
- **Plan for NAT only where needed.** Machine builders often use fixed internal ranges inside a machine and a one-to-one or one-to-many NAT at the machine boundary so that identical machines do not clash. [Inference] This is a common pattern, but the details vary by vendor and site policy.

#### Step 2: Choose the Subnet Size

Count the devices expected in a subnet over its life, add a growth margin, and round up to the next power of two.

$$h = \lceil \log_2(N_{devices} \times (1 + g) + 2) \rceil$$

where $g$ is the growth margin (for example 0.5 for 50%) and $h$ is the number of host bits. The prefix length is $32 - h$.

**Worked example: sizing the PLC subnet**

Assumptions: 40 PLCs and controllers today, 50% growth margin.

- Required: $40 \times 1.5 + 2 = 62$ addresses.
- $\log_2(62) \approx 5.95$, so $h = 6$.
- Prefix length: $32 - 6 = 26$, giving a `/26` with 62 usable hosts.

**Output:** a `/26` fits exactly. Because 62 usable hosts equals the requirement with no slack, many designers would choose a `/25` (126 usable hosts) for a safety margin. [Inference] Whether to add slack beyond the growth margin depends on the plant's expansion plans.

**Small subnets reduce broadcast domains.** Industrial Ethernet protocols use multicast and broadcast, and EtherNet/IP and PROFINET traffic grows with device count. [Unverified] Some vendors recommend keeping one control VLAN to a few hundred devices or fewer. Confirm the recommended limit with the vendor of the protocol in use.

#### Step 3: Allocate by Zone and Function

A good plan lets a person infer the zone from the address alone. One common technique is to assign the **second or third octet** to the zone or area.

**Example hierarchical plan for the site** (illustrative)

| Octet pattern | Meaning |
| --- | --- |
| `10.<site>.<vlan-or-area>.<host>` | Site number in the second octet, function in the third |

| VLAN | Function | Subnet | Gateway | Notes |
| --- | --- | --- | --- | --- |
| 10 | Enterprise (reference only) | `10.10.0.0/24` | `10.10.0.1` | Owned by IT |
| 20 | Industrial DMZ | `10.20.0.0/24` | `10.20.0.1` | Jump host, patch server, historian mirror |
| 30 | Supervisory (SCADA, HMI) | `10.30.0.0/24` | `10.30.0.1` | Servers and operator stations |
| 40 | Control (PLCs, controllers) | `10.40.0.0/24` | `10.40.0.1` | Static addresses only |
| 50 | Field I/O, drives, remote I/O | `10.50.0.0/23` | `10.50.0.1` | Larger block for many devices |
| 60 | Vision and cameras | `10.60.0.0/24` | `10.60.0.1` | High bandwidth |
| 70 | Wireless access points and mobile | `10.70.0.0/24` | `10.70.0.1` | Segregated from control |
| 99 | Network management | `10.99.0.0/24` | `10.99.0.1` | Switch and firewall management |

**Within a subnet, reserve host ranges by device type.** Doing so makes a quick visual check possible.

| Host Range | Use |
| --- | --- |
| `.1` | Default gateway (router or layer-3 switch) |
| `.2` to `.9` | Network infrastructure (redundant gateway partners, switches in the subnet) |
| `.10` to `.99` | Controllers, one block per line or area |
| `.100` to `.199` | Drives and remote I/O, numbered by machine |
| `.200` to `.239` | HMIs, panels, and engineering laptops with reserved leases |
| `.240` to `.254` | Reserved for temporary and commissioning use |

**Key Points**

- Use the **last octet consistently** across subnets for equivalent roles (for example, gateway always `.1`).
- **Tie addresses to physical identity** where possible, such as the machine number or the rack position. A technician can then predict an address from a device label.
- **Document the rule, not just the result.** A rule lets new devices be allocated correctly without guessing.

#### Step 4: Decide Static, Reserved, or Dynamic

| Method | Used For | Notes |
| --- | --- | --- |
| Static (set on the device) | PLCs, drives, remote I/O, switches | Most reliable, but every device is configured individually and must be recorded |
| DHCP reservation (MAC-to-IP binding) | HMIs, cameras, engineering PCs | Central control and no manual entry on the device, but depends on the DHCP server being available |
| Dynamic DHCP pool | Guests, temporary laptops (in a separate VLAN) | Do not use for control devices |
| Device naming (PROFINET) | PROFINET IO devices | The name is the primary identity, the IP is assigned by the controller at start-up. [Unverified] Behavior varies by vendor and configuration, so confirm in the device manual. |
| BOOTP or DCP assignment | Initial commissioning of some devices | Used for first-time address setting |

**Worked example: handling a PROFINET device replacement.** A PROFINET IO device is replaced. The controller recognizes the new device by its **station name**, assigns the stored IP address, and resumes. Therefore the **device name** must be recorded in the documentation alongside the IP address, or the replacement cannot be commissioned quickly.

#### Step 5: Use Subnetting Correctly

**Worked example: dividing `10.40.0.0/22` into four equal subnets**

`/22` has 10 host bits, giving 1,024 addresses. Four equal subnets need 2 extra network bits, giving `/24` blocks.

| Subnet | Network Address | Usable Range | Broadcast |
| --- | --- | --- | --- |
| 1 | `10.40.0.0/24` | `10.40.0.1` to `10.40.0.254` | `10.40.0.255` |
| 2 | `10.40.1.0/24` | `10.40.1.1` to `10.40.1.254` | `10.40.1.255` |
| 3 | `10.40.2.0/24` | `10.40.2.1` to `10.40.2.254` | `10.40.2.255` |
| 4 | `10.40.3.0/24` | `10.40.3.1` to `10.40.3.254` | `10.40.3.255` |

**Variable-length subnetting.** Unequal needs can use differently sized blocks. For example, from `10.50.0.0/24`:

| Purpose | Block | Usable Hosts |
| --- | --- | --- |
| Line 1 I/O | `10.50.0.0/26` | 62 |
| Line 2 I/O | `10.50.0.64/26` | 62 |
| Packaging | `10.50.0.128/27` | 30 |
| Spare | `10.50.0.160/27` | 30 |
| Reserved for future | `10.50.0.192/26` | 62 |

Subnet blocks must start on a multiple of their own size. A `/26` block (64 addresses) must start at an address ending in `.0`, `.64`, `.128`, or `.192`.

**Output:** the five blocks do not overlap and exactly fill the `/24`: $64 + 64 + 32 + 32 + 64 = 256$.

#### Step 6: IPv6 and Dual Stack

Most industrial control equipment still uses IPv4. [Inference] Based on observed industry patterns, IPv6 support in PLCs and field devices is limited and uneven compared with IT equipment, so check each device's specification. A plan should record whether IPv6 is enabled, disabled, or blocked at the boundary on each segment, and should not leave IPv6 enabled by accident on devices that nobody monitors.

### VLAN Plan and Layer-2 Design

| Item | Document |
| --- | --- |
| VLAN ID and name | Short, descriptive names (`CTRL-PLC`, `FIELD-IO`) |
| Purpose and zone | What the VLAN carries and why it exists |
| Subnet and gateway | The matching IP block |
| Tagged (trunk) ports | Which uplinks carry the VLAN |
| Untagged (access) ports | Which ports belong to the VLAN |
| Native VLAN | Set to an unused VLAN on trunks. Avoid using VLAN 1 for data |
| Spanning tree or ring protocol | Which protocol, which root or ring manager, which blocked port |
| Multicast handling | IGMP snooping and querier settings, where required by the industrial protocol |
| Quality of Service | DSCP or priority marking for time-critical traffic |

**Worked example: VLAN ID sizing.** VLAN IDs use 12 bits, giving $2^{12} = 4096$ values, with IDs 0 and 4095 reserved, so usable IDs run from 1 to 4094. Many sites use a numbering scheme tied to the subnet (for example VLAN 40 matches `10.40.x.x`), which is easy to remember and audit.

### Naming Conventions

**Refresher:** a **naming convention** is a rule that builds a device name from its attributes, so names are unique, sortable, and meaningful.

**Example pattern:** `<site>-<area>-<type>-<number>`

| Name | Meaning |
| --- | --- |
| `PLT1-PKG-PLC-01` | Plant 1, packaging area, PLC number 1 |
| `PLT1-PKG-SW-03` | Plant 1, packaging area, switch number 3 |
| `PLT1-PKG-DRV-114` | Plant 1, packaging area, drive number 114 |
| `PLT1-CP07-HMI-01` | Plant 1, control panel 7, HMI number 1 |

**Rules**

- Use only letters, digits, and hyphens. [Unverified] Some device types restrict names. PROFINET station names, for example, are limited to lowercase letters, digits, and hyphens or dots in specific positions, so verify each protocol's naming rules before adopting a convention.
- Use the **same name** for the same device in the diagram, the address list, the PLC project, the SCADA tag database, and the physical label.
- Use leading zeros to keep alphabetical sorting correct (`01`, `02`, `10`).
- Avoid names that encode information that changes, such as the operator's name or a temporary project name.

### Asset Inventory

An **asset inventory** lists every networked device with enough detail to manage and secure it.

| Field | Example |
| --- | --- |
| Asset ID | `A-004127` |
| Device name | `PLT1-PKG-PLC-01` |
| Description | Packaging line main PLC |
| Manufacturer and model | Vendor and catalog number |
| Serial number | From the nameplate |
| Hardware revision | As labeled |
| Firmware version | As read from the device |
| IP address and subnet mask | `10.40.0.11/24` |
| Gateway | `10.40.0.1` |
| MAC address | `00:1D:9C:12:34:56` |
| VLAN | 40 |
| Switch and port | `PLT1-PKG-SW-01`, `Gi1/0/14` |
| Location | Panel `CP-07`, rack position 2 |
| Protocols and ports in use | EtherNet/IP (TCP 44818, UDP 2222) |
| Owner and support contact | Controls team, vendor |
| Install date and warranty end | Dates |
| Criticality | High, medium, or low |
| Configuration backup location | Path or backup system reference |
| Notes | Anything unusual |

**Keeping it accurate**

- **Combine manual and automatic sources.** Manual entry captures intent. Automated discovery (switch MAC tables, ARP tables, LLDP neighbor data, passive network monitoring) shows what is really connected.
- **Compare periodically.** A difference between the documented list and the observed network is either an undocumented device or a stale record, and both need follow-up.
- **Avoid active scanning on live control networks without planning.** Some industrial devices handle unexpected traffic poorly. [Inference] Passive monitoring is generally the lower-risk starting point, but each site should confirm acceptable methods with the device vendors.

### Switch Port Maps and Cable Schedules

**Switch port map example**

| Switch | Port | Mode | VLAN | Connected Device | Cable ID | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `PLT1-PKG-SW-01` | Gi1/0/1 | Trunk | 30, 40, 50, 99 | Uplink to `PLT1-CORE-SW-01` | `C-0001` | Fiber, ring port |
| `PLT1-PKG-SW-01` | Gi1/0/2 | Trunk | 30, 40, 50, 99 | Uplink to `PLT1-PKG-SW-02` | `C-0002` | Fiber, ring port |
| `PLT1-PKG-SW-01` | Gi1/0/11 | Access | 40 | `PLT1-PKG-PLC-01` | `C-0011` | Main PLC |
| `PLT1-PKG-SW-01` | Gi1/0/14 | Access | 50 | `PLT1-PKG-DRV-114` | `C-0014` | Conveyor drive |
| `PLT1-PKG-SW-01` | Gi1/0/24 | Access | 99 | Unused |  | Shut down, parked in unused VLAN |

**Cable schedule fields:** cable ID, type (Cat6A, M12 D-coded, multimode fiber), length, end A (cabinet, panel, port), end B, route or tray, install date, and test result.

**Labeling rules**

- Label **both ends** of every cable with the cable ID.
- Label ports and devices with their **names** and IP addresses where practical.
- Use a legible, durable label type suitable for the environment (heat, oil, washdown).
- Keep **unused ports shut down** and moved to an unused VLAN, and record them as such.

### Configuration Backups and Version Control

**Refresher:** a **configuration backup** is a saved copy of a device's settings or program that allows restoring a replacement device to the same state.

| Device Type | What to Back Up |
| --- | --- |
| PLC and controller | Project file, plus the firmware version used |
| HMI and SCADA | Application, screens, tag database, alarm configuration |
| Managed switch and router | Running configuration |
| Firewall | Rules, objects, and the exported configuration |
| Drive | Parameter set |
| Server and workstation | Image or system backup, plus application data |

**Practices**

- **Back up after every change** and on a schedule.
- **Store backups off the device and off the single site** (for example in a secured repository with controlled access), and **test restoration** at least occasionally.
- **Version configurations** with date, author, and change reason. Text-based device configurations (switches, firewalls) can be stored in a version control system, which shows exactly what changed between two versions.
- **Record firmware versions with the backup**, because a project saved from one firmware version may not load into a device with a different one.
- **Protect backups.** They can contain passwords, keys, and network details, so apply access control and encryption.

### Zone and Conduit Documentation

IEC 62443 describes a **zone** as a group of assets with common security requirements and a **conduit** as a communication path between zones. Documenting these makes firewall rules reviewable.

**Conduit matrix example** (illustrative)

| ID | Source Zone | Destination Zone | Protocol and Port | Purpose | Direction | Action | Owner |
| --- | --- | --- | --- | --- | --- | --- | --- |
| C-01 | Supervisory | Control | EtherNet/IP (TCP 44818, UDP 2222) | SCADA reads controller tags | Bidirectional | Allow | Controls |
| C-02 | DMZ | Supervisory | OPC UA (TCP 4840) | Historian mirror update | DMZ to Supervisory | Allow | IT/OT |
| C-03 | Enterprise | DMZ | HTTPS (TCP 443) | Reports and dashboards | Enterprise to DMZ | Allow | IT |
| C-04 | Enterprise | Control | Any | None permitted |  | Deny | Security |
| C-05 | DMZ | Control | Any | None permitted directly |  | Deny | Security |

**Key Points**

- Each rule should have an **ID, purpose, owner, and review date**.
- Define a **default deny** and document the exceptions.
- Review rules periodically and remove those no longer needed.
- Port numbers shown are those commonly published for each protocol. Confirm them against the vendor documentation of the products in use.

### Documentation Workflow

```mermaid
flowchart TD
    A["Collect requirements: devices, zones, growth, security needs"] --> B["Choose address space and coordinate with IT"]
    B --> C["Design zones, VLANs, and subnet sizes"]
    C --> D["Assign host ranges, names, and reservation rules"]
    D --> E["Draw logical and physical diagrams"]
    E --> F["Review with controls, IT, security, and maintenance staff"]
    F --> G{"Approved?"}
    G -->|"No"| C
    G -->|"Yes"| H["Implement: configure devices and label cables"]
    H --> I["Verify: compare as-built network to the documents"]
    I --> J["Back up configurations and release documents as the baseline"]
    J --> K["Operate: update documents through change management"]
    K --> L["Audit periodically and correct differences"]
    L --> K
```

### Change Management and Document Control

**Refresher:** **change management** is a controlled process for proposing, reviewing, approving, implementing, and recording changes.

**Every change should update the documents.** A change is not finished until the diagrams, address list, asset inventory, and backups match the new reality.

| Step | Action |
| --- | --- |
| 1. Request | Describe the change, the reason, and the affected devices |
| 2. Assess | Check the address plan, the VLAN plan, and the conduit matrix for effects |
| 3. Approve | Obtain approval from the process owner and network owner |
| 4. Schedule | Choose a window with operations staff |
| 5. Prepare | Take backups and write a rollback plan |
| 6. Implement | Make the change as specified |
| 7. Verify | Test, and compare to the expected result |
| 8. Document | Update diagrams, lists, and backups, and record the change |
| 9. Close | Confirm the documents are released |

**Document control rules**

- **Revision numbering** on every document (for example `Rev C`), with date and author.
- **One authoritative location** for each document, with access control and a clear owner.
- **Redlines for in-progress changes**, then merge them into the next revision.
- **As-built verification** after each project: someone other than the installer compares the documents to the physical network.
- **Retention policy** for old revisions.

### Tools

| Tool Category | Examples | Use |
| --- | --- | --- |
| Diagramming | General drawing tools, network diagram software | Logical and physical diagrams |
| IP address management (IPAM) | Open-source and commercial IPAM systems, or a controlled spreadsheet for small sites | Tracking subnets and addresses |
| Network discovery and monitoring | Passive OT monitoring platforms, SNMP-based monitors, switch MAC and ARP tables, LLDP | Comparing documentation to reality |
| Configuration backup | Vendor backup tools, network configuration managers, version control | Device configuration history |
| Asset management and CMDB | Commercial platforms or a maintained database | Inventory and relationships |
| Packet capture | Wireshark with a mirror port or tap | Verifying addresses and traffic |

Product names change often through mergers and rebranding, so confirm current tools and licensing before selecting. [Inference] For small sites, a well-structured spreadsheet in a controlled location can serve as an address list, but it relies on discipline. Larger sites benefit from a tool that enforces uniqueness and records history.

**Example: a minimal address-list CSV layout**



```
name,ip,mask,gateway,vlan,mac,switch,port,location,owner
PLT1-PKG-PLC-01,10.40.0.11,255.255.255.0,10.40.0.1,40,00:1D:9C:12:34:56,PLT1-PKG-SW-01,Gi1/0/11,CP-07,Controls
PLT1-PKG-DRV-114,10.50.0.114,255.255.254.0,10.50.0.1,50,00:1D:9C:AB:CD:EF,PLT1-PKG-SW-01,Gi1/0/14,CP-07,Controls
```

**Example: checking for duplicate addresses in the list (Python)**

The script assumes the CSV layout above in a file named `addresses.csv`.

```python
import csv
from collections import Counter

with open("addresses.csv", newline="") as f:
    rows = list(csv.DictReader(f))

counts = Counter(r["ip"] for r in rows)
duplicates = [ip for ip, n in counts.items() if n > 1]

if duplicates:
    print("Duplicate IP addresses:", ", ".join(sorted(duplicates)))
else:
    print("No duplicate IP addresses found.")
```

**Example: validating that each address lies inside its subnet (Python)**

The standard `ipaddress` module checks the address against the stated gateway and mask.

```python
import csv
import ipaddress

with open("addresses.csv", newline="") as f:
    for r in csv.DictReader(f):
        net = ipaddress.ip_network(f"{r['gateway']}/{r['mask']}", strict=False)
        ip = ipaddress.ip_address(r["ip"])
        if ip not in net:
            print(f"{r['name']}: {ip} is outside {net}")
        elif ip in (net.network_address, net.broadcast_address):
            print(f"{r['name']}: {ip} is a reserved network or broadcast address")
```

### Verification and Auditing

**Verification checks**

- **Duplicate address check.** Compare the address list with ARP tables and monitoring data.
- **Port-to-device check.** Compare the switch port map with the switch's MAC address table and LLDP neighbor data.
- **Unknown device check.** List MAC addresses seen on the network that are not in the inventory.
- **Firmware check.** Compare the installed versions with the inventory and with vendor advisories.
- **Rule review.** Compare firewall rules with the conduit matrix.
- **Backup test.** Restore a backup to a spare or lab device, and confirm it works.
- **Physical walk-down.** Compare labels, cabling, and cabinets with the diagrams.

**Useful command-line checks** (the exact syntax varies by operating system and device)

| Task | Typical Command |
| --- | --- |
| Test reachability | `ping 10.40.0.11` |
| Show the local ARP table | `arp -a` |
| Show the path to a device | `tracert 10.40.0.11` (Windows) or `traceroute 10.40.0.11` (Linux) |
| Show a switch's MAC table | Vendor-specific, for example `show mac address-table` on many switches |
| Show neighbor devices | Vendor-specific, for example `show lldp neighbors` on many switches |
| Show interface addresses | `ipconfig /all` (Windows) or `ip addr` (Linux) |

### Industrial-Specific Considerations

- **Protocol-specific addressing.** PROFINET uses device names plus IPs. EtherNet/IP uses IPs and, on some devices, BOOTP or DHCP at commissioning. Modbus TCP uses IPs and unit IDs. EtherCAT slaves within a segment use station addresses rather than IPs. Fieldbuses such as PROFIBUS and DeviceNet use node addresses (for example PROFIBUS addresses 0 to 126 and DeviceNet MAC IDs 0 to 63). Include these non-IP addresses in the documentation as well.
- **Machine-builder networks.** Machines often arrive with their own internal network. Record the internal addressing, the boundary device, and any NAT mappings. Require machine builders to deliver network documentation in an agreed format as part of the contract.
- **Redundancy protocols.** Document ring protocols (for example MRP, DLR, RSTP, or vendor-specific protocols), the manager or root device, and the expected failover behavior. Include the blocked port in normal operation.
- **Time synchronization.** Document the time source (NTP or PTP), the server addresses, and which devices use them. Consistent time stamps make logs and troubleshooting meaningful.
- **Remote access.** Document every remote access path, who uses it, how it is authenticated, and how it is logged.
- **Wireless.** Record SSIDs, VLAN mappings, access point locations, and the security settings in use.
- **Environmental and safety systems.** Safety networks (for example CIP Safety or PROFIsafe traffic) and building systems need their own records, and their separation from the standard control network should be documented.

### Common Pitfalls

- **Documenting once and never again.** Documents decay as soon as the first undocumented change is made. Tie updates to change management.
- **Using factory-default address ranges.** New devices appear with conflicting addresses and cause outages.
- **Overlapping address space with partners or IT.** The conflict appears only when a VPN or merger connects the networks.
- **Subnets too small for growth.** Renumbering a live control network is expensive and risky.
- **Subnets too large.** Large flat networks produce heavy broadcast and multicast traffic and expand the impact of a fault.
- **Recording only IP addresses.** Without the names, MACs, switch ports, and locations, an address alone does not help find the device.
- **Inconsistent names.** The same device with three different names in the PLC, SCADA, and diagram wastes time in every troubleshooting session.
- **VLAN 1 for production traffic.** It is the default and often carries management and protocol traffic. Use a deliberate VLAN design.
- **No record of non-IP addresses.** Fieldbus node addresses, PROFINET names, and Modbus unit IDs are as important as IPs.
- **Storing documents only on one engineer's laptop.** The knowledge leaves when the person does.
- **Backups never tested.** A backup that cannot be restored is not a backup.
- **Skipping as-built verification.** The drawings show the design, not the installation.
- **Unrestricted access to the documents.** Network diagrams and address lists help attackers, so control access to them as sensitive information.

### Verification Checkpoints

**Checkpoint 2.** Answer before moving on:

1. A control subnet must hold 90 devices today and allow 50% growth. What prefix length is needed, and how many usable addresses does it provide?
2. Can a `/26` block start at `10.50.0.32`? Why or why not?
3. Why must a PROFINET device's station name be recorded in addition to its IP address?
4. List four fields in an asset inventory that help someone locate a failed device physically.
5. Why should every change update the documents before it is considered finished?

*Answers:* (1) Required: $90 \times 1.5 + 2 = 137$ addresses, and $\log_2(137) \approx 7.1$, so $h = 8$ and the prefix is `/24`, with 254 usable addresses. (2) No. A `/26` block has 64 addresses and must begin at a multiple of 64 (`.0`, `.64`, `.128`, `.192`). `10.50.0.32` is a multiple of 32 only. (3) The controller identifies a PROFINET IO device by its station name and then assigns the IP address, so a replacement device must be given the same name before it can resume operation. (4) Examples: switch name, switch port, location (panel or room), rack position, cable ID. (5) Otherwise the documents no longer match the network, which causes errors and delays in later troubleshooting and changes, and defeats the purpose of having them.

**Conclusion**

Network documentation and addressing plans turn an industrial network from a collection of devices into a managed system. A good addressing plan starts from a private address space coordinated with IT, divides it into appropriately sized subnets mapped to zones and VLANs, and reserves host ranges by device role so addresses carry meaning. A complete documentation set adds logical and physical diagrams, a VLAN plan, a naming standard, an asset inventory, switch port maps, cable schedules, configuration backups, and a zone-and-conduit matrix. The set stays useful only if change management updates it with every change, and if periodic verification compares it with what is actually on the wire. [Inference] Based on observed industry patterns, the most common cause of long outages is not a lack of equipment but a lack of accurate information about it, so the effort spent on documentation is usually recovered the first time a fault must be traced under time pressure.

**Next Steps**

- IPv4 subnetting practice with variable-length subnet masks
- VLAN design, trunking, and spanning tree or ring redundancy protocols
- Network segmentation with IEC 62443 zones and conduits
- Industrial DMZ design and secure remote access
- Passive OT network monitoring and asset discovery
- Configuration management and backup automation for PLCs and switches
- Commissioning checklists and as-built verification procedures

**Related Topics**

- The Purdue model and industrial network architecture
- Industrial Ethernet switches and managed network features
- DHCP, DNS, and NTP in industrial networks
- Network redundancy protocols (RSTP, MRP, DLR, PRP, HSR)
- OT cybersecurity frameworks (IEC 62443, NIST SP 800-82)
- Change management and document control for control systems
- PROFINET, EtherNet/IP, and Modbus TCP addressing