## Installing and Verifying ROS2

### Overview

ROS2 (Robot Operating System 2) is distributed as binary packages for supported Linux, Windows, and macOS platforms, with Ubuntu Linux receiving first-tier support. Installation involves configuring package repositories, installing the distribution, setting up environment variables, and validating the installation with built-in example nodes. This section covers installation on Ubuntu (the reference platform), environment configuration, and verification procedures applicable across ROS2 distributions such as Humble Hawksbill, Iron Irwini, and Jazzy Jalisco.

### Choosing a Distribution

ROS2 distributions follow a naming convention using consecutive letters of the alphabet, with new releases roughly annually. Long Term Support (LTS) releases receive five years of support and are recommended for production or teaching environments where stability matters more than access to the newest features.

| Distribution | Ubuntu Base | Support Type | EOL |
| --- | --- | --- | --- |
| Humble Hawksbill | 22.04 (Jammy) | LTS | May 2027 |
| Iron Irwini | 22.04 (Jammy) | Standard | Nov 2024 |
| Jazzy Jalisco | 24.04 (Noble) | LTS | May 2029 |

**Key Points**

- Match the ROS2 distribution to your Ubuntu release; mismatched combinations are unsupported and often fail during dependency resolution.
- LTS distributions are the safer default for long-running robotics projects and curricula.
- [Inference] Non-LTS distributions may lack packages in `apt` after their end-of-life date, since maintainers stop building binaries for retired releases.

### Locale Configuration

ROS2 requires a UTF-8 locale. Most modern desktop installations already satisfy this, but the setup should be confirmed explicitly:

```bash
locale  # check for UTF-8

sudo apt update && sudo apt install locales
sudo locale-gen en_US en_US.UTF-8
sudo update-locale LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8
export LANG=en_US.UTF-8

locale  # verify settings
```

### Enabling Required Repositories

ROS2 packages are not part of the default Ubuntu repositories. The Ubuntu Universe repository and the ROS2 apt repository must both be enabled.

```bash
sudo apt install software-properties-common
sudo add-apt-repository universe
```

Add the ROS2 GPG key and repository source:

```bash
sudo apt update && sudo apt install curl -y
sudo curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key \
  -o /usr/share/keyrings/ros-archive-keyring.gpg

echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] http://packages.ros.org/ros2/ubuntu $(. /etc/os-release && echo $UBUNTU_CODENAME) main" | \
  sudo tee /etc/apt/sources.list.d/ros2.list > /dev/null
```

This command substitutes the running system's architecture and Ubuntu codename automatically, so the same script is portable across supported Ubuntu releases without manual edits.

### Installing ROS2 Packages

Update the package index and install a desktop variant, which bundles core middleware, client libraries, RViz2, demo packages, and common tools:

```bash
sudo apt update
sudo apt upgrade

sudo apt install ros-jazzy-desktop
```

Installation variants differ in scope:

- **`ros-<distro>-desktop`**: Full install — communication libraries, GUI tools (RViz2, rqt), simulation demos.
- **`ros-<distro>-ros-base`**: Headless/minimal install — communication libraries and command-line tools only, no GUI. Preferred for onboard robot computers or CI containers.
- **`ros-<distro>-desktop-full`**: Adds simulation packages (historically Gazebo integration) on top of the desktop variant.

**Example**

```bash
# Minimal, headless install suited to an embedded SBC
sudo apt install ros-jazzy-ros-base

# Development tools (colcon, rosdep, etc.)
sudo apt install ros-dev-tools
```

### Environment Setup

Every new shell session must source the ROS2 setup script to populate environment variables (`PATH`, `PYTHONPATH`, `AMENT_PREFIX_PATH`) that let the shell locate ROS2 executables and libraries.

```bash
source /opt/ros/jazzy/setup.bash
```

To avoid sourcing manually every session, append it to the shell's startup file:

```bash
echo "source /opt/ros/jazzy/setup.bash" >> ~/.bashrc
```

For `zsh` users, `setup.zsh` is provided as an equivalent.

**Key Points**

- Sourcing only affects the current shell; a new terminal without the `.bashrc` entry will not see ROS2 commands.
- Sourcing multiple distributions in the same shell (e.g., Humble then Jazzy) causes environment variable conflicts. Only one distribution's setup script should be active per shell session.
- Workspaces built with `colcon` provide their own `install/setup.bash`, which must be sourced **after** the underlying distribution's setup script, since it layers workspace-local packages on top of the base install.

### Verifying the Installation

The standard verification uses ROS2's built-in `demo_nodes_cpp` and `demo_nodes_py` talker/listener example, which exercises the DDS-based publish/subscribe pipeline end-to-end.

Open two separate terminals, sourcing ROS2 in each.

**Terminal 1 (Talker):**

```bash
source /opt/ros/jazzy/setup.bash
ros2 run demo_nodes_cpp talker
```

**Terminal 2 (Listener):**

```bash
source /opt/ros/jazzy/setup.bash
ros2 run demo_nodes_py listener
```

**Output**



```
[INFO] [talker]: Publishing: 'Hello World: 1'
[INFO] [listener]: I heard: [Hello World: 1]
[INFO] [talker]: Publishing: 'Hello World: 2'
[INFO] [listener]: I heard: [Hello World: 2]
```

A successful exchange confirms that the DDS middleware, node discovery, and inter-process serialization are all functioning correctly, since the two nodes are separate OS processes communicating purely through the ROS2 graph rather than shared memory or direct linkage.

### Verification Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260">
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222">ROS2 Talker/Listener Verification (svg_diagram)</text>
<rect x="40" y="60" width="200" height="90" rx="8" fill="#e3eefc" stroke="#3b6ea5" stroke-width="1.5" />
<text x="140" y="95" text-anchor="middle" font-size="13" font-weight="bold" fill="#222">talker</text>
<text x="140" y="115" text-anchor="middle" font-size="11" fill="#444">demo_nodes_cpp</text>
<text x="140" y="130" text-anchor="middle" font-size="11" fill="#444">Process A</text>
<rect x="480" y="60" width="200" height="90" rx="8" fill="#e3eefc" stroke="#3b6ea5" stroke-width="1.5" />
<text x="580" y="95" text-anchor="middle" font-size="13" font-weight="bold" fill="#222">listener</text>
<text x="580" y="115" text-anchor="middle" font-size="11" fill="#444">demo_nodes_py</text>
<text x="580" y="130" text-anchor="middle" font-size="11" fill="#444">Process B</text>
<rect x="270" y="60" width="180" height="90" rx="8" fill="#fdf1e0" stroke="#c98a2b" stroke-width="1.5" />
<text x="360" y="90" text-anchor="middle" font-size="12" font-weight="bold" fill="#222">DDS Middleware</text>
<text x="360" y="108" text-anchor="middle" font-size="11" fill="#444">Topic: /chatter</text>
<text x="360" y="124" text-anchor="middle" font-size="11" fill="#444">Discovery + Serialization</text>
<line x1="240" y1="105" x2="270" y2="105" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="450" y1="105" x2="480" y2="105" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />

<text x="360" y="190" text-anchor="middle" font-size="11" fill="#555">Two independent OS processes exchange messages solely via the ROS2 graph,</text>

<text x="360" y="206" text-anchor="middle" font-size="11" fill="#555">confirming node discovery and pub/sub transport work without shared code.</text>

</svg>

### Additional Verification: `ros2 doctor`

The `ros2 doctor` command performs an automated environment health check, reporting on platform compatibility, network configuration, and package consistency:

```bash
ros2 doctor
```

For a more terse summary suitable for scripting or CI logs:

```bash
ros2 doctor --report
```

**Key Points**

- `ros2 doctor` flags common misconfigurations such as missing `ROS_DOMAIN_ID` uniqueness across machines on the same network, or QoS mismatches.
- It does not replace the talker/listener test, since it does not validate wire-level communication; it validates configuration only.

### Verifying Command-Line Tools and Introspection

Beyond the demo nodes, confirm the CLI toolchain is fully wired:

```bash
ros2 node list        # should list /talker and /listener while both run
ros2 topic list       # should include /chatter
ros2 topic echo /chatter
ros2 topic hz /chatter
```

**Example**



```
$ ros2 node list
/listener
/talker

$ ros2 topic list
/chatter
/parameter_events
/rosout
```

The presence of `/parameter_events` and `/rosout` alongside `/chatter` confirms that ROS2's implicit infrastructure topics — used for dynamic parameter change notifications and centralized logging — are also operating correctly.

### Common Installation Issues

| Symptom | Likely Cause | Resolution |
| --- | --- | --- |
| `ros2: command not found` | Setup script not sourced | Source `/opt/ros/<distro>/setup.bash`, verify `.bashrc` entry |
| Listener receives nothing | Mismatched `ROS_DOMAIN_ID` between terminals | Ensure both shells share the same (or default/unset) `ROS_DOMAIN_ID` |
| `apt` cannot find `ros-<distro>-desktop` | Repository not added, or codename mismatch | Re-check `/etc/apt/sources.list.d/ros2.list`, re-run `apt update` |
| GPG key errors during `apt update` | Expired or missing keyring file | Re-fetch `ros.key` and regenerate `/usr/share/keyrings/ros-archive-keyring.gpg` |
| Nodes on same machine can't see each other | Firewall blocking DDS multicast/discovery traffic | Allow UDP traffic used by the DDS implementation (default: Fast DDS) on loopback/LAN |

[Unverified] Exact firewall port ranges depend on the configured DDS vendor (Fast DDS, Cyclone DDS, etc.) and are not fixed across all installations.

### Installation Flow (Mermaid)

```mermaid
flowchart TD
    A[Set locale to UTF-8] --> B[Add Universe repository]
    B --> C[Add ROS2 GPG key + apt source]
    C --> D[apt update && apt upgrade]
    D --> E[Install ros-distro-desktop or ros-base]
    E --> F[Source setup.bash]
    F --> G[Run talker/listener test]
    G --> H{Messages exchanged?}
    H -->|Yes| I[Installation verified]
    H -->|No| J[Check ROS_DOMAIN_ID, firewall, sourcing]
    J --> F
```

### Next Steps

- **Workspace and Package Creation**: Setting up a `colcon` workspace, creating Python (`ament_python`) and C++ (`ament_cmake`) packages
- **Understanding Nodes, Topics, Publishers, and Subscribers**
- **`rosdep` and Dependency Management**
- **DDS Vendor Configuration and `ROS_DOMAIN_ID` Isolation**
- **ROS2 Command-Line Interface (`ros2` CLI) Deep Dive**
- **Using `ros2 doctor` and `ros2 wtf` for Diagnostics**