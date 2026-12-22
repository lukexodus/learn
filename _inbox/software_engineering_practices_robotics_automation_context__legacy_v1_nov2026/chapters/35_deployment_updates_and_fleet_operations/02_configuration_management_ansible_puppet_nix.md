## Configuration Management (Ansible, Puppet, Nix)


### Overview

**Configuration management (CM)** is the practice of describing the desired state of a computer system (packages, files, services, users, kernel parameters, network settings) as code, and using tooling to bring machines to that state and keep them there. A CM tool replaces ad hoc administration (logging in and typing commands) with versioned, reviewable, repeatable definitions.

For robotics fleets, CM answers questions that appear as soon as there is more than one robot:

- Which packages, kernel parameters, udev rules, and services should every robot of this hardware class have?
- How do site-specific and robot-specific settings (network, device paths, calibration location) differ from the common baseline?
- How do we prove what a given robot is running, and detect or correct drift?
- How do we rebuild a failed compute module so it matches its predecessor?

Three tools represent three different philosophies:

| Tool | Model | Core idea |
| --- | --- | --- |
| **Ansible** | Agentless, push-based by default; procedural task lists that are written to be idempotent | Connect over SSH (or other transports), run modules that check and change state |
| **Puppet** | Agent-based, pull-based; declarative resource catalog | An agent periodically requests a compiled catalog from a server and enforces it |
| **Nix** (with NixOS) | Purely functional package and system builds; declarative and content-addressed | A system is the output of a function of its inputs, so identical inputs yield identical results and old versions remain available |

Other tools exist in the same space (Chef, Salt, CFEngine, Terraform for provisioning infrastructure, Guix as a Nix relative). The concepts below transfer between them.

**Key Points**

- **Idempotence** is the central property: applying the same configuration repeatedly produces the same end state and makes no changes after the first successful application.
- **Desired state vs. procedure.** Puppet and Nix are declarative (you state the end result). Ansible tasks are ordered steps that describe state through idempotent modules, so a poorly chosen module (`shell`, `command`) can break idempotence.
- **Mutable vs. immutable.** Ansible and Puppet change a running system in place and therefore can drift. Nix builds a new system generation and switches to it atomically, with rollback.
- **Push vs. pull.** Robots are frequently offline, behind NAT, or on cellular links. Pull-based agents suit that reality. Push-based tools need a reachable target or a staging mechanism.
- **Configuration management is not a safety mechanism.** A convergence run can restart services or change parameters. Robot-specific safety conditions (idle, docked, adequate battery) must gate any change that affects a running robot.
- Often the best design combines tools: image-based provisioning for the OS and applications, CM for the baseline and drift control, and a data layer for per-robot values.

### Core Concepts

| Concept | Meaning |
| --- | --- |
| **Desired state** | The declared target configuration of a node |
| **Convergence** | Making the actual state match the desired state |
| **Idempotence** | Re-applying changes nothing when the system already matches. Formally, for an apply operation $f$ and state $s$: $f(f(s)) = f(s)$ |
| **Drift** | Divergence between actual and desired state caused by manual changes, partial failures, or external software |
| **Inventory / node classification** | The mapping of machines to roles and variables |
| **Idempotent resource / module** | A unit of configuration that checks current state before acting |
| **Catalog** | Puppet's compiled, node-specific graph of resources |
| **Derivation** | Nix's build recipe, a function from inputs to a store path |
| **Generation** | A numbered NixOS system version that can be selected or rolled back |
| **Role / profile** | Layered grouping: a profile configures a technology, a role combines profiles for a machine type |
| **Facts** | Discovered properties of a node (OS, architecture, interfaces, hardware) |
| **Check mode / noop / dry run** | Predicting changes without applying them |

#### Convergence Over Time

If a fleet of $N$ robots receives a configuration change and each robot applies it at its next check-in, with check-ins independent and each robot reachable with probability $p$ per interval, the expected fraction converged after $k$ intervals is

$$C(k) = 1 - (1-p)^k$$

**Example**

With $p = 0.6$ (robots are reachable 60% of the time), $C(1) = 0.60$, $C(3) = 1 - 0.4^3 = 0.936$, and $C(5) \approx 0.990$. A pull-based design converges on its own as robots come online, but the fleet is unavoidably in mixed states during the transition. Configuration and interfaces must tolerate that skew.

### Comparison

| Dimension | Ansible | Puppet | Nix / NixOS |
| --- | --- | --- | --- |
| **Language** | YAML playbooks with Jinja2 templating; Python modules | Puppet DSL (declarative); Hiera for data | Nix expression language (lazy, functional) |
| **Architecture** | Control node runs `ansible-playbook`; no agent on targets (needs SSH and Python on Linux targets for most modules) | Puppet Server compiles catalogs; `puppet agent` on each node | Evaluate and build on a builder or the target; binary caches distribute outputs |
| **Execution** | Push (also `ansible-pull` for pull mode) | Pull on an interval (default 30 minutes), or on demand | Rebuild and switch (`nixos-rebuild`), or deploy tools such as colmena, deploy-rs, or NixOps |
| **Drift handling** | Only corrected when a playbook runs | Agent continuously enforces on each run | Root filesystem and store are largely read-only; configuration is rebuilt, so drift is limited to mutable state paths |
| **Rollback** | Not built in; you write a reverse playbook or restore a snapshot | Not built in; revert code and re-converge | Built in: boot-menu generations and `nixos-rebuild --rollback` |
| **Reproducibility** | Depends on package repositories and module versions | Depends on package repositories and module versions | Strong, especially with flakes and pinned inputs |
| **Learning curve** | Gentle | Moderate | Steep |
| **Ecosystem** | Very large collections of modules and roles | Large module forge, mature enterprise tooling | Very large nixpkgs repository; smaller robotics-specific coverage |
| **Typical robotics role** | Provisioning, ad hoc fleet operations, orchestrating other tools | Continuous baseline enforcement on long-lived machines | Reproducible OS images and development environments; whole-system declaration |

Capabilities, defaults, and licensing change across versions and editions (for example, Puppet is offered in open-source and commercial distributions), so verify against current documentation.

```mermaid
flowchart TD
    A{"What is the main need?"}
    A -- "Bootstrap and orchestrate many heterogeneous machines, mostly reachable" --> B["Ansible"]
    A -- "Continuous enforcement on long-lived, mostly connected machines" --> C["Puppet or Ansible with ansible-pull"]
    A -- "Bit-for-bit reproducible systems with atomic rollback" --> D["NixOS or Nix on top of another OS"]
    A -- "Immutable A/B images with minimal on-device change" --> E["Yocto, Ubuntu Core, or OSTree with an A/B update agent"]
    B --> F["Often combined: image for the base, CM for site and robot overlays"]
    C --> F
    D --> F
    E --> F
```

### Configuration Management for Robots: Design Considerations

| Consideration | Implication |
| --- | --- |
| **Intermittent connectivity** | Prefer pull-based convergence, or staged push via a site gateway. A run must be safe if it is interrupted at any point |
| **Resource-constrained devices** | Puppet agent (Ruby) and Python on the target consume memory and storage. Ansible needs Python on the target. Nix builds can be heavy, so prefer binary caches or build on a separate machine |
| **Mixed architectures** | `amd64` and `arm64` machines appear together. Tools expose architecture as facts, and Nix requires cached or built outputs for each system |
| **Real-time and latency sensitivity** | A convergence run uses CPU, I/O, and may restart services. Schedule runs in maintenance windows, or limit with cgroups, `nice`, and `ionice` |
| **Safety** | Gate service restarts, kernel parameter changes, and device configuration on robot state. Do not let CM touch safety-controller firmware |
| **Hardware variants** | Use facts and EEPROM-derived variables to apply the right udev rules, device trees, and drivers |
| **Secrets** | Never keep secrets in plain text in a repository. Use a vault, encrypted data, or a secret manager (see below) |
| **Layered change domains** | The OS image, the CM baseline, the application delivery system, and data (maps, calibration) have different owners and cadences. Avoid two tools managing the same resource |
| **Auditability** | Keep the CM repository under review, record which commit each robot last applied, and report it to the fleet inventory |

#### Where CM Fits in the Fleet Stack

| Layer | Typical tool |
| --- | --- |
| Bootloader and kernel | Image build (Yocto, Buildroot) or NixOS |
| Base OS image and slots | Image build plus A/B updater |
| Host baseline configuration (users, SSH, firewall, time sync, udev, kernel parameters, services) | **Ansible, Puppet, or Nix** |
| Container runtime or snap daemon configuration | **Ansible, Puppet, or Nix** |
| Robot applications | Containers, snaps, or packages, delivered by the update agent |
| Per-robot data (calibration, maps) | Data packages and backups |
| Secrets and identity | Provisioning and a secret manager |

### Ansible

#### Architecture

(svg_diagram) Ansible Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="100%" role="img" aria-label="(svg_diagram) Ansible architecture">
<title>(svg_diagram) Ansible Architecture</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222">(svg_diagram) Ansible Architecture</text>
<rect x="20" y="50" width="330" height="250" rx="10" fill="#e3f2fd" stroke="#1565c0" />
<text x="185" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Control node</text>
<rect x="40" y="90" width="140" height="44" rx="8" fill="#ffffff" stroke="#1565c0" />
<text x="110" y="117" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Playbooks and roles</text>
<rect x="195" y="90" width="140" height="44" rx="8" fill="#ffffff" stroke="#1565c0" />
<text x="265" y="117" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Inventory</text>
<rect x="40" y="148" width="140" height="44" rx="8" fill="#ffffff" stroke="#1565c0" />
<text x="110" y="175" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Variables, vault</text>
<rect x="195" y="148" width="140" height="44" rx="8" fill="#ffffff" stroke="#1565c0" />
<text x="265" y="175" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Collections, modules</text>
<rect x="40" y="206" width="295" height="44" rx="8" fill="#fff3e0" stroke="#e65100" />
<text x="187" y="233" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">ansible-core engine (SSH connection plugin)</text>
<text x="185" y="280" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">Optionally a job runner or web UI for scheduling and RBAC</text>
<rect x="520" y="50" width="360" height="75" rx="10" fill="#e8f5e9" stroke="#2e7d32" />
<text x="700" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Robot A (arm64)</text>
<text x="700" y="98" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">SSH daemon + Python; module copied, run, removed</text>
<rect x="520" y="140" width="360" height="75" rx="10" fill="#e8f5e9" stroke="#2e7d32" />
<text x="700" y="164" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Robot B (amd64)</text>
<text x="700" y="188" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">SSH daemon + Python; module copied, run, removed</text>
<rect x="520" y="230" width="360" height="75" rx="10" fill="#e8f5e9" stroke="#2e7d32" />
<text x="700" y="254" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Site gateway or jump host</text>
<text x="700" y="278" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Bastion for robots behind NAT</text>
<path d="M350,100 H520" stroke="#444" stroke-width="2" fill="none" marker-end="url(#ansarrow)" />
<path d="M350,180 H520" stroke="#444" stroke-width="2" fill="none" marker-end="url(#ansarrow)" />
<path d="M350,265 H520" stroke="#444" stroke-width="2" fill="none" marker-end="url(#ansarrow)" />
</svg>

Key facts:

- **Control node**: any machine with Ansible installed (Linux or macOS; Windows through WSL). Targets need no resident agent.
- **Managed nodes**: Linux targets typically need SSH and a Python interpreter. Windows targets use WinRM or SSH. Network devices have dedicated connection plugins.
- **Execution of a task**: Ansible generates a small module program, copies it to the target, runs it, collects JSON results, and removes it.
- **Packaging**: `ansible-core` provides the engine, and **collections** (namespaced bundles of modules, plugins, roles) provide most functionality, installed with `ansible-galaxy`.
- **Control surfaces**: the `ansible` ad hoc CLI, `ansible-playbook`, `ansible-pull`, and optional job-runner platforms (AWX or commercial Automation Platform) that add scheduling, RBAC, and logging.

#### Inventory

An inventory lists hosts and groups. Variables attach to hosts and groups, and more specific scopes override more general ones.

**Example** (YAML inventory for a small fleet)

```yaml
# inventory/fleet.yml
all:
  vars:
    ansible_user: svc-fleet
    ansible_python_interpreter: /usr/bin/python3
  children:
    robots:
      children:
        amr:
          hosts:
            robot-017:
              ansible_host: 10.20.1.17
              robot_serial: AMR-000017
            robot-018:
              ansible_host: 10.20.1.18
              robot_serial: AMR-000018
        arm_cells:
          hosts:
            cell-004:
              ansible_host: 10.30.4.10
              robot_serial: ARM-000004
    site_factory_a:
      hosts:
        robot-017:
        robot-018:
    site_warehouse_b:
      hosts:
        cell-004:
```

```yaml
# inventory/group_vars/amr.yml
robot_class: amr
ros_distro: humble
required_packages:
  - chrony
  - can-utils
  - ethtool
kernel_cmdline_extra: "isolcpus=2-3"
```

```yaml
# inventory/host_vars/robot-017.yml
lidar_serial_port: /dev/ttyUSB0
ros_domain_id: 42
```

For fleets that change frequently, use a **dynamic inventory** (a script or plugin that pulls hosts from a CMDB, cloud API, or fleet backend) so the inventory is not hand-maintained.

Variable precedence in Ansible is intricate (about twenty levels). A practical rule: put defaults in roles, shared values in `group_vars`, per-machine values in `host_vars`, and avoid command-line overrides except for deliberate one-off runs. The documentation lists the full order.

#### Playbooks, Tasks, and Modules

A **playbook** contains one or more **plays**. A play maps a group of hosts to a list of **tasks**. Each task calls a **module** with arguments. Most core modules (`ansible.builtin.package`, `apt`, `copy`, `template`, `service`, `user`, `lineinfile`, `sysctl`) are idempotent. The `command` and `shell` modules are not idempotent unless you add `creates`, `removes`, or `changed_when` conditions.

**Example** (a robot baseline)

```yaml
# playbooks/robot-baseline.yml
- name: Baseline configuration for robot compute platforms
  hosts: robots
  become: true
  gather_facts: true
  serial: "20%"                 # roll through the fleet in batches
  max_fail_percentage: 10       # stop the play if too many hosts fail

  pre_tasks:
    - name: Refuse to change a robot that is not idle
      ansible.builtin.uri:
        url: "http://127.0.0.1:8080/state"    # hypothetical local state endpoint on the robot
        return_content: true
      register: robot_state
      failed_when: robot_state.json.mode not in ['idle', 'docked']
      changed_when: false

  tasks:
    - name: Install baseline packages
      ansible.builtin.apt:
        name: "{{ required_packages }}"
        state: present
        update_cache: true
        cache_valid_time: 3600

    - name: Deploy chrony configuration
      ansible.builtin.template:
        src: chrony.conf.j2
        dest: /etc/chrony/chrony.conf
        owner: root
        group: root
        mode: "0644"
        validate: "chronyd -p -f %s"      # check syntax; not all tools support this style
      notify: Restart chrony

    - name: Install udev rules for robot peripherals
      ansible.builtin.copy:
        src: "udev/{{ robot_class }}.rules"
        dest: /etc/udev/rules.d/90-robot.rules
        mode: "0644"
      notify: Reload udev

    - name: Set sysctl values for DDS and network buffers
      ansible.posix.sysctl:
        name: "{{ item.key }}"
        value: "{{ item.value }}"
        sysctl_set: true
        state: present
        reload: true
      loop: "{{ sysctl_settings | dict2items }}"

    - name: Ensure service account exists
      ansible.builtin.user:
        name: robot
        shell: /bin/bash
        groups: [dialout, video]
        append: true

    - name: Harden SSH daemon
      ansible.builtin.lineinfile:
        path: /etc/ssh/sshd_config.d/10-fleet.conf
        create: true
        mode: "0644"
        line: "{{ item }}"
      loop:
        - "PasswordAuthentication no"
        - "PermitRootLogin no"
      notify: Reload sshd

  handlers:
    - name: Restart chrony
      ansible.builtin.service:
        name: chrony
        state: restarted

    - name: Reload udev
      ansible.builtin.command: udevadm control --reload-rules
      changed_when: true

    - name: Reload sshd
      ansible.builtin.service:
        name: ssh
        state: reloaded
```

Notes:

- **Handlers** run once at the end of a play, and only if a notifying task reported a change. This keeps services from restarting needlessly.
- **`serial`** limits how many hosts are processed concurrently, which provides a built-in canary or batch rollout.
- Variables such as `sysctl_settings` come from `group_vars` or role defaults.
- Module names, parameters, and the `ansible.posix` collection requirement depend on installed collection versions.

Templates use Jinja2:

```jinja
{# templates/chrony.conf.j2 #}
{% for server in ntp_servers %}
server {{ server }} iburst
{% endfor %}
makestep 1.0 3
rtcsync
{% if has_ptp_hardware | default(false) %}
refclock PHC /dev/ptp0 poll 2
{% endif %}
```

#### Idempotence in Practice

| Pattern | Idempotent? | Fix or note |
| --- | --- | --- |
| `apt: name=pkg state=present` | Yes | Preferred |
| `copy` or `template` | Yes (compares checksum) | Preferred |
| `shell: echo "line" >> /etc/file` | No (appends every run) | Use `lineinfile` or `blockinfile` |
| `command: make install` | No | Use `creates:` to guard, or package the software |
| `command: systemctl restart x` | No | Use the `service` module with a handler |
| `command: some-tool --apply` | Unknown | Add `changed_when` and `failed_when` based on the tool's output |

Verification: run the playbook twice. The second run should report zero `changed` tasks. Use check mode and diff mode to preview:

```bash
ansible-playbook -i inventory/fleet.yml playbooks/robot-baseline.yml --check --diff
ansible-playbook -i inventory/fleet.yml playbooks/robot-baseline.yml --limit robot-017
ansible-playbook -i inventory/fleet.yml playbooks/robot-baseline.yml --list-tasks
```

Check mode cannot predict everything (tasks that depend on the result of an earlier changed task, or modules that do not support it), so it is guidance and not a guarantee.

#### Roles and Collections

A **role** is a standard directory layout that groups tasks, templates, files, defaults, and handlers for one concern.

```text
roles/
  ros2_runtime/
    defaults/main.yml        # lowest-precedence variables (safe defaults)
    vars/main.yml            # higher-precedence internal variables
    tasks/main.yml
    handlers/main.yml
    templates/
    files/
    meta/main.yml            # dependencies, supported platforms
    molecule/                # tests (see below)
```

Use roles for reusable concerns (`chrony`, `ssh_hardening`, `container_runtime`, `can_interfaces`, `ros2_runtime`) and compose them in a play:

```yaml
- hosts: amr
  become: true
  roles:
    - role: chrony
    - role: ssh_hardening
    - role: can_interfaces
      vars:
        can_bitrate: 500000
    - role: container_runtime
```

Pin external dependencies in `requirements.yml` so builds are reproducible:

```yaml
collections:
  - name: ansible.posix
    version: 1.5.4
  - name: community.general
    version: 8.6.0
roles:
  - name: example.some_role
    version: 2.1.0
```

Version numbers above are placeholders. Install with `ansible-galaxy install -r requirements.yml`.

#### Secrets with Ansible Vault

Ansible Vault encrypts variable files or individual values so they can live in version control.

```bash
ansible-vault create inventory/group_vars/all/vault.yml
ansible-vault encrypt_string 'S3cretValue' --name 'fleet_registry_token'
ansible-playbook -i inventory/fleet.yml playbooks/robot-baseline.yml --vault-id prod@prompt
```

Vault protects values at rest in the repository, and Ansible decrypts them in memory on the control node. Secrets are sent to targets as task arguments or file contents, so mark tasks with `no_log: true` to keep them out of logs. Many teams instead fetch secrets at runtime from an external manager with lookup plugins. Do not rely on Vault alone for per-robot long-term device secrets. Prefer hardware-backed identity (see the provisioning topics).

#### Pull Mode for Intermittent Fleets

`ansible-pull` inverts the model. Each robot runs a scheduled job that clones a Git repository and applies a local playbook against itself.

**Example**

```ini
# /etc/systemd/system/ansible-pull.service
[Unit]
Description=Apply fleet configuration with ansible-pull
After=network-online.target
Wants=network-online.target

[Service]
Type=oneshot
ExecStart=/usr/bin/ansible-pull \
  --url https://git.example.com/fleet/config.git \
  --checkout release-2026-10 \
  --only-if-changed \
  --purge \
  local.yml
Nice=10
IOSchedulingClass=idle
```

```ini
# /etc/systemd/system/ansible-pull.timer
[Timer]
OnBootSec=5min
OnUnitActiveSec=30min
RandomizedDelaySec=10min

[Install]
WantedBy=timers.target
```

Design points:

- `RandomizedDelaySec` spreads load so the whole fleet does not hit the Git server simultaneously.
- Pin to a reviewed branch, tag, or commit, and verify commit signatures where policy requires it. An unpinned `main` branch turns every merge into an immediate fleet-wide change.
- The repository must be reachable from the robot, and access credentials need scoping (read-only deploy keys, per-robot or per-fleet).
- Run results should be reported to the backend, since the control node does not see them.

#### Testing and Quality

| Tool | Purpose |
| --- | --- |
| `ansible-lint` | Static analysis and style rules |
| `yamllint` | YAML syntax and style |
| **Molecule** | Role testing framework: creates instances (containers or VMs), converges, checks idempotence, and runs verification |
| `--check --diff` | Dry-run prediction |
| CI pipeline | Run lint and Molecule on every change; test on both `amd64` and `arm64` where feasible |

A Molecule scenario converges a role twice and fails if the second run reports changes. Containers do not run systemd, kernel parameters, or udev the way real hardware does, so use VMs or hardware-in-the-loop rigs for tests of those behaviors.

### Puppet

#### Architecture

| Component | Role |
| --- | --- |
| **Puppet Server** | Compiles catalogs from code, data, and node facts; serves files; acts as a certificate authority by default |
| **Puppet agent** | Runs on each node: collects facts (via **Facter**), requests a catalog, applies it, and sends a report |
| **PuppetDB** (optional) | Stores facts, catalogs, and reports; enables queries and exported resources |
| **Hiera** | Hierarchical data lookup that separates data from code |
| **Environments** | Separate code trees (for example `production`, `staging`) that nodes are assigned to |
| **Facter** | Discovers node facts such as OS, architecture, memory, and network interfaces, and supports custom facts |

Agent run cycle:

```mermaid
sequenceDiagram
    participant A as Puppet agent (robot)
    participant S as Puppet Server
    participant D as PuppetDB
    A->>A: Facter collects facts
    A->>S: Request catalog (facts, certificate)
    S->>S: Classify node, resolve Hiera data, compile catalog
    S-->>A: Catalog (resource graph)
    A->>A: Compare each resource with system state and enforce
    A->>S: Send report (changes, failures)
    S->>D: Store facts, catalog, report
    Note over A,S: Repeats on an interval (default 30 minutes)
```

The agent authenticates to the server using TLS certificates. A new node generates a key and submits a certificate signing request, which is signed by an administrator (or by an autosign policy, which should be restricted because naive autosigning lets any machine obtain a certificate). This model resembles the device-identity enrollment flow, and the signing policy deserves the same care.

Puppet can also run **agentless in standalone mode** with `puppet apply`, which compiles and applies local manifests without a server. This is useful for single-board robots without a reachable server, and for image builds.

#### The Puppet Language

Puppet manifests describe **resources**: typed, named bundles of attributes. The order in which resources are written does not determine order of application. Dependencies are expressed with relationship metaparameters (`require`, `before`, `notify`, `subscribe`) and chaining arrows, and Puppet builds a dependency graph from them. Unrelated resources may be applied in any consistent order.

**Example** (equivalent in spirit to the Ansible baseline)

```puppet
# modules/robot_baseline/manifests/init.pp
class robot_baseline (
  Array[String]         $packages        = ['chrony', 'can-utils', 'ethtool'],
  Array[String]         $ntp_servers     = ['0.pool.ntp.org', '1.pool.ntp.org'],
  Hash[String, String]  $sysctl_settings = {},
  String                $robot_class     = 'amr',
) {

  package { $packages:
    ensure => installed,
  }

  file { '/etc/chrony/chrony.conf':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => epp('robot_baseline/chrony.conf.epp', { 'ntp_servers' => $ntp_servers }),
    require => Package['chrony'],
    notify  => Service['chrony'],
  }

  service { 'chrony':
    ensure => running,
    enable => true,
  }

  file { '/etc/udev/rules.d/90-robot.rules':
    ensure => file,
    mode   => '0644',
    source => "puppet:///modules/robot_baseline/udev/${robot_class}.rules",
    notify => Exec['reload-udev'],
  }

  exec { 'reload-udev':
    command     => '/usr/bin/udevadm control --reload-rules',
    refreshonly => true,       # runs only when notified
  }

  $sysctl_settings.each |String $key, String $value| {
    sysctl { $key:
      ensure => present,
      value  => $value,
    }
  }

  user { 'robot':
    ensure     => present,
    shell      => '/bin/bash',
    groups     => ['dialout', 'video'],
    membership => minimum,
    managehome => true,
  }
}
```

```puppet
# modules/robot_baseline/templates/chrony.conf.epp
<%- | Array[String] $ntp_servers | -%>
<% $ntp_servers.each |$s| { -%>
server <%= $s %> iburst
<% } -%>
makestep 1.0 3
rtcsync
```

Notes:

- Every resource has a **type** (`package`, `file`, `service`, `user`, `exec`, `cron`, `mount`, and many from modules), a **title**, and **attributes**. Puppet's providers translate that into platform-specific actions (for example `apt` or `dnf` for `package`).
- Parameters on a class have **data types**, which catch errors at compile time.
- `exec` resources should use `refreshonly`, `creates`, `onlyif`, or `unless` so they are idempotent.
- The `sysctl` type used above comes from a module (for example `puppet/augeasproviders_sysctl` or equivalent), and available types depend on installed modules.

#### Roles, Profiles, and Data

The **roles and profiles** pattern keeps code organized:

| Layer | Contains | Example |
| --- | --- | --- |
| **Component modules** | Generic management of one technology | `chrony`, `ssh`, `docker` |
| **Profile classes** | Site-specific configuration of a technology stack, composed from component modules | `profile::robot_time`, `profile::robot_container_runtime` |
| **Role classes** | A business description of a machine type, composed only of profiles | `role::amr`, `role::arm_cell` |
| **Node classification** | Each node gets exactly one role | `robot-017` has `role::amr` |

**Hiera** supplies data by hierarchy, so differences between sites and robots live in YAML rather than in code.

```yaml
# hiera.yaml
version: 5
defaults:
  datadir: data
  data_hash: yaml_data
hierarchy:
  - name: "Per-robot"
    path: "nodes/%{trusted.certname}.yaml"
  - name: "Per-site"
    path: "sites/%{facts.site}.yaml"
  - name: "Per-class"
    path: "classes/%{facts.robot_class}.yaml"
  - name: "Common"
    path: "common.yaml"
```

```yaml
# data/sites/factory_a.yaml
robot_baseline::ntp_servers:
  - ntp.factory-a.example.com
```

Lookup walks the hierarchy from top to bottom, and the first match wins (for a priority lookup). Custom facts such as `site` and `robot_class` can be provided by an external fact script or a file in `/etc/puppetlabs/facter/facts.d/` written during provisioning.

#### Operations

**Example**

```bash
# On an agent
sudo puppet agent --test                       # one run, verbose
sudo puppet agent --test --noop                # predict changes without applying
sudo puppet agent --test --environment staging # try another environment

# Standalone, no server
sudo puppet apply --modulepath=./modules -e 'include role::amr'

# Static checks
puppet parser validate modules/robot_baseline/manifests/init.pp
puppet-lint modules/robot_baseline
```

Agent settings in `puppet.conf` (interval, environment, server) and defaults vary by version. Tune the run interval to the fleet's connectivity, and use `splay` to spread load.

```ini
# /etc/puppetlabs/puppet/puppet.conf (excerpt)
[agent]
server       = puppet.fleet.example.com
environment  = production
runinterval  = 1h
splay        = true
splaylimit   = 15m
```

For robots, useful patterns are:

- A **site proxy or compile server** at each site, so robots reach a local server even when the internet link is down.
- `puppet apply` from a locally cached copy of the code for fully offline machines, with periodic code sync.
- The **noop** mode as a policy for sensitive resources: set `noop => true` on a specific resource to report but not enforce.
- Reports sent to PuppetDB or an external system to build a fleet compliance dashboard.

#### Secrets with Puppet

Puppet code and Hiera data are normally stored in Git, so store secrets encrypted. Common approaches are **hiera-eyaml** (encrypts individual values with a public key, decrypted on the server), integration with an external secret manager through lookup functions, or marking values with the `Sensitive` data type so they are redacted in logs and reports. Treat the Puppet Server as a high-value target, since it can see decrypted data for every node.

#### Testing Puppet Code

| Tool | Purpose |
| --- | --- |
| `puppet parser validate`, `puppet-lint` | Syntax and style |
| **rspec-puppet** | Unit tests on compiled catalogs ("this class must contain a file with these properties") |
| **Litmus** or **Beaker** | Acceptance tests on real or containerized systems |
| `puppet apply --noop` | Dry-run prediction |
| **r10k** or **Code Manager** | Deploy environments from Git branches |

### Nix and NixOS

#### The Nix Model

Nix is a package manager and build system with a functional model. The ideas that differ most from Ansible and Puppet:

| Idea | Meaning |
| --- | --- |
| **Purity** | A build can depend only on its declared inputs, and the sandbox enforces this. The same inputs should give the same outputs |
| **Nix store** | All build outputs live under `/nix/store/<hash>-<name>`, where the hash covers the build recipe and all dependencies. The store is read-only and shared |
| **Multiple versions coexist** | Different versions of a library live at different store paths, so applications never conflict |
| **Derivation** | A low-level build description (inputs, builder, arguments). Nix evaluates expressions into derivations and builds them |
| **Profiles and generations** | A user or system profile is a symlink to a store path, and each change creates a new generation. Switching is an atomic symlink change |
| **Binary caches** | Prebuilt outputs are downloaded when the hash matches, so most machines do not compile |
| **Garbage collection** | Store paths not referenced by any generation or GC root can be deleted |

Content-addressing for build recipes means two systems evaluating the same inputs produce the same store paths. Bit-for-bit identical binaries additionally depend on the build being deterministic (reproducible), which many but not all packages achieve.

```mermaid
flowchart LR
    A["Nix expressions (configuration.nix, flake.nix)"] --> B["Evaluation"]
    B --> C["Derivations (.drv)"]
    C --> D{"Output already in a binary cache?"}
    D -- "Yes" --> E["Download store path"]
    D -- "No" --> F["Build in sandbox"]
    F --> E
    E --> G["/nix/store/hash-name"]
    G --> H["New system generation (profile symlink)"]
    H --> I["Activate: switch-to-configuration"]
    I --> J["Previous generation retained for rollback"]
```

#### The Nix Language in Brief

Nix is a lazy, dynamically typed, purely functional language. Core constructs:

```nix
# Attribute sets, functions, let-bindings, and string interpolation
let
  robotName = "robot-017";
  greeting = name: "Hello, ${name}";
  settings = {
    maxSpeed = 1.0;
    sensors = [ "lidar" "imu" ];
  };
in {
  message = greeting robotName;
  speed   = settings.maxSpeed;
  inherit (settings) sensors;
}
```

Functions take one argument (multi-argument functions are curried, or take an attribute set with named arguments). `lib.mkIf`, `lib.mkMerge`, `lib.mkDefault`, and `lib.mkForce` help the NixOS module system combine definitions with priorities.

#### NixOS: Declarative Systems

On **NixOS**, the entire operating system (packages, services, users, kernel parameters, files in `/etc`) is generated from `configuration.nix` and modules. Services are configured through typed options.

**Example** (a robot baseline module)

```nix
# modules/robot-baseline.nix
{ config, lib, pkgs, ... }:

let
  cfg = config.robot.baseline;
in {
  options.robot.baseline = {
    enable = lib.mkEnableOption "baseline robot configuration";
    ntpServers = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ "0.pool.ntp.org" "1.pool.ntp.org" ];
      description = "NTP servers used by chrony.";
    };
    robotClass = lib.mkOption {
      type = lib.types.enum [ "amr" "arm-cell" ];
      description = "Hardware class of this robot.";
    };
  };

  config = lib.mkIf cfg.enable {
    services.chrony = {
      enable = true;
      servers = cfg.ntpServers;
    };

    services.openssh = {
      enable = true;
      settings = {
        PasswordAuthentication = false;
        PermitRootLogin = "no";
      };
    };

    users.users.robot = {
      isNormalUser = true;
      extraGroups = [ "dialout" "video" ];
    };

    environment.systemPackages = with pkgs; [ can-utils ethtool ];

    boot.kernel.sysctl = {
      "net.core.rmem_max" = 26214400;
    };

    services.udev.extraRules = ''
      SUBSYSTEM=="tty", ATTRS{idVendor}=="0403", SYMLINK+="robot_lidar"
    '';

    networking.firewall.allowedUDPPorts = lib.optionals (cfg.robotClass == "amr") [ 7400 7401 ];
  };
}
```

```nix
# hosts/robot-017.nix
{ ... }: {
  imports = [ ../modules/robot-baseline.nix ];
  networking.hostName = "robot-017";
  robot.baseline = {
    enable = true;
    robotClass = "amr";
    ntpServers = [ "ntp.factory-a.example.com" ];
  };
  system.stateVersion = "24.05";   # set once from the install release; do not casually change
}
```

Option names and module structure vary between NixOS releases.

Observations:

- **The module system** merges settings from many modules and checks types. A mistake (a wrong type, a missing required option) fails at evaluation time, before anything changes on the robot.
- **State is separate from configuration.** Files under `/var` and `/home` persist across generations. Nix manages immutable parts, and mutable state (calibration, maps, databases) needs its own backup and migration strategy.
- `system.stateVersion` records the release whose stateful defaults the machine was installed with. It does not pin package versions.

#### Flakes and Pinning

**Flakes** are an (officially still marked experimental in many releases) mechanism for hermetic, versioned Nix projects. A `flake.nix` declares inputs (such as nixpkgs at a specific revision) and outputs (system configurations, packages, dev shells), and `flake.lock` pins exact input revisions with hashes.

**Example**

```nix
# flake.nix
{
  description = "Robot fleet configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";
  };

  outputs = { self, nixpkgs, ... }:
    let
      mkRobot = { system, hostModule }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [ ./modules/robot-baseline.nix hostModule ];
        };
    in {
      nixosConfigurations = {
        robot-017 = mkRobot { system = "aarch64-linux"; hostModule = ./hosts/robot-017.nix; };
        robot-018 = mkRobot { system = "x86_64-linux";  hostModule = ./hosts/robot-018.nix; };
      };

      devShells.x86_64-linux.default =
        nixpkgs.legacyPackages.x86_64-linux.mkShell {
          packages = with nixpkgs.legacyPackages.x86_64-linux; [ cmake colcon ];
        };
    };
}
```

```bash
nix flake lock                       # create or update flake.lock
nix flake update                     # deliberately bump inputs
nix build .#nixosConfigurations.robot-017.config.system.build.toplevel
sudo nixos-rebuild switch --flake .#robot-017
sudo nixos-rebuild test   --flake .#robot-017      # activate without making it the boot default
sudo nixos-rebuild switch --rollback               # return to the previous generation
```

Commit `flake.lock`. It is what makes "the same configuration" mean the same packages tomorrow. Whether flakes are enabled by default, and their stability status, depends on the Nix version and distribution, so check the current documentation.

#### Generations and Rollback

Every `nixos-rebuild switch` creates a new system generation and adds a boot entry. If a change breaks networking or a service, the previous generation can be selected from the bootloader menu, or by command. For headless robots this is a major benefit, but note the limits:

| Rollback covers | Rollback does not cover |
| --- | --- |
| Packages, system configuration files in `/etc` generated by Nix, service definitions, kernel and initrd selection | Mutable state in `/var` or `/home` (database migrations, calibration files, recorded data) |
| Boot-time selection of an older generation | Firmware flashed to microcontrollers or peripherals |
| Atomic switching of the system profile | Hardware or BIOS settings changed outside Nix |

Combine with a boot-counting or automatic-fallback mechanism (for example systemd-boot's boot assessment, or a hardware watchdog plus a "known good" generation) so a robot that fails to come up reverts without a technician. Verify that your bootloader and release support it.

```bash
nix-env --list-generations --profile /nix/var/nix/profiles/system
sudo nix-collect-garbage --delete-older-than 30d    # reclaim space, but keep rollback targets
```

#### Deploying Nix Configurations to Robots

| Approach | How it works | Notes |
| --- | --- | --- |
| **Local rebuild on the robot** | Robot has the flake and runs `nixos-rebuild` | Builds can be slow and memory-hungry on small boards; use binary caches |
| **Build on a server, copy the closure** | `nixos-rebuild --target-host` or `nix copy` pushes a prebuilt system closure over SSH | Efficient for fleets, requires reachability |
| **Dedicated deployment tools** | colmena, deploy-rs, morph, and similar | Parallel deploys, health-check and rollback logic, tags |
| **Pull-based auto-upgrade** | `system.autoUpgrade` module fetches a flake and switches on a schedule | Simple; pin to a reviewed ref and add reboot windows |
| **Prebuilt images** | Build an SD or disk image from the configuration (`nixos-generators` and similar) | Used at provisioning time |

**Example** (pull-based upgrade pinned to a release ref)

```nix
system.autoUpgrade = {
  enable = true;
  flake = "git+https://git.example.com/fleet/nixos-config?ref=release-2026-10";
  dates = "02:00";
  randomizedDelaySec = "45min";
  allowReboot = false;       # reboot only in a controlled window
};
```

Binary caches are central. An organization-run cache (Attic, Cachix, or a simple signed HTTP or S3-compatible store) holds prebuilt closures for the fleet's architectures. Cache signing keys prevent a compromised cache from serving malicious builds, and robots should trust only the keys you control.

```nix
nix.settings = {
  substituters = [ "https://cache.fleet.example.com" ];
  trusted-public-keys = [ "cache.fleet.example.com-1:BASE64PUBLICKEYPLACEHOLDER=" ];
};
```

The key shown is a placeholder.

#### Nix Without NixOS

Nix can run on top of another Linux (or macOS) as a package manager:

| Tool | Purpose |
| --- | --- |
| `nix shell`, `nix develop`, `nix-shell` | Reproducible development environments with exact toolchain versions |
| **Home Manager** | Declarative user environment (dotfiles, user packages) |
| `nix profile` | Install packages into a user profile atomically |
| **System Manager or similar projects** | Experimental declarative configuration of non-NixOS systems (project maturity varies) |

For robotics, a Nix development shell is a practical way to pin compilers, CMake, and ROS 2-related dependencies across a team. ROS 2 support in Nix comes from community overlays (for example nix-ros-overlay), so check which distributions and packages are available and maintained before depending on it.

#### Secrets in Nix

The Nix store is world-readable, and evaluated configuration is stored in it. **Never place plain-text secrets in Nix expressions**, since they would be copied into `/nix/store`. Use secret-management tools that decrypt at activation time into a runtime path such as `/run/secrets`: **sops-nix** (SOPS-encrypted files with age or cloud KMS keys), **agenix** (age-encrypted files keyed to host SSH keys), or credentials loaded by systemd services (`LoadCredential`). Reference secrets by path, not by value.

```nix
# sops-nix example (module option names depend on the version)
sops.defaultSopsFile = ./secrets/fleet.yaml;
sops.age.keyFile = "/var/lib/sops-nix/key.txt";
sops.secrets."registry/token" = { owner = "root"; };

# The service reads the file at runtime
systemd.services.fleet-agent.serviceConfig.EnvironmentFile = config.sops.secrets."registry/token".path;
```

#### Strengths and Costs of Nix for Robots

| Strengths | Costs |
| --- | --- |
| Reproducible systems, strong version pinning, and atomic rollback | Steep learning curve; the language and module system need study |
| Whole-system declaration, including services, users, and `/etc` | Smaller community coverage of robotics and ROS 2 packaging than Debian-based paths |
| Safe experimentation: build and `test` before switching | Storage grows with generations until garbage-collected |
| Single repository can define development shells, CI builds, and robot systems | Vendor BSPs and proprietary drivers (GPU, camera SDKs) often need packaging work, particularly for Jetson-class modules and out-of-tree kernel modules |
| Evaluation catches many misconfigurations before deployment | Some NixOS options and targets (embedded boards) have less polished support than x86-64 |

### Combining the Tools

Tools are complements as often as competitors.

| Pattern | Description |
| --- | --- |
| **Image for the base, CM for overlays** | Yocto or vendor image provides the OS. Ansible or Puppet applies site and robot overlays on first boot and periodically |
| **Ansible bootstraps Puppet** | Ansible installs and registers the Puppet agent (or applies initial configuration), and Puppet maintains the baseline |
| **Ansible orchestrates Nix** | Ansible triggers `nixos-rebuild` or `nix copy` in controlled batches with pre-checks and post-checks |
| **Nix builds, Ansible deploys** | Nix produces reproducible artifacts (containers, binaries), Ansible places them and restarts services |
| **CM for the host, containers for applications** | CM manages the OS, container runtime, and kernel parameters. Application delivery uses images pulled by digest |
| **Ansible for ad hoc fleet operations** | One-off tasks (collect logs, check a version, rotate a credential) across many robots, run with `--limit` and batches |

Rule: **one owner per resource.** If Puppet manages `/etc/chrony/chrony.conf`, Ansible must not also write it. Overlapping control produces flapping changes (each tool undoing the other).

### Fleet Rollout Patterns for Configuration Changes

A configuration change deserves the same discipline as a software release.

1. **Review and test.** Changes go through pull requests, lint, unit tests, and role tests in CI.
2. **Simulate or dry-run.** Use check mode, `--noop`, or `nixos-rebuild build` / `test` to preview.
3. **Stage rings.** Apply to lab rigs, then canary robots, then wider rings (the same ring concept used for software releases).
4. **Gate on robot state.** Skip robots that are mid-mission, carrying a load, or low on battery.
5. **Batch and break on failure.** Ansible `serial` and `max_fail_percentage`, Puppet environments assigned per ring, or Nix deployment tools with health checks.
6. **Verify after apply.** Check that services are active, key topics publish, and time sync is healthy before widening the rollout.
7. **Report.** Each robot reports the configuration revision it runs, so the inventory shows which version each machine has.

**Example** (canary-then-fleet with Ansible, using tags in inventory)

```bash
# Ring 1: lab robots
ansible-playbook -i inventory/fleet.yml playbooks/robot-baseline.yml --limit ring1
# Verify health
ansible -i inventory/fleet.yml ring1 -m ansible.builtin.command -a "systemctl is-active chrony"
# Ring 2: canary
ansible-playbook -i inventory/fleet.yml playbooks/robot-baseline.yml --limit ring2
# Ring 3: remainder, in batches (serial is set inside the playbook)
ansible-playbook -i inventory/fleet.yml playbooks/robot-baseline.yml --limit 'robots:!ring1:!ring2'
```

#### Configuration Safety on Moving Machines

| Hazard | Mitigation |
| --- | --- |
| Service restart during motion | Gate on robot state; restart safety-relevant services only in a maintenance mode |
| Kernel parameter or CPU isolation change mid-mission | Apply at boot or in a maintenance window; verify real-time behavior after the change |
| Network reconfiguration cutting the robot off | Use "test" modes with automatic revert (for example staged network changes that roll back if connectivity is lost), and keep an out-of-band access path |
| A partial run leaves the system inconsistent | Prefer atomic mechanisms (Nix generations, package transactions, file replacement via temp file and rename); design tasks so interruption at any step is recoverable |
| Wrong inventory selects the wrong robots | Require `--limit` for risky playbooks, require confirmation prompts, and verify target lists with `--list-hosts` |
| Safety parameter changes | Keep safety limits in signed, reviewed configuration with separate change control, not in general CM runs |

### Drift Detection and Compliance

| Tool or technique | Purpose |
| --- | --- |
| Puppet reports and PuppetDB queries | Continuous enforcement and per-node change history |
| `ansible-playbook --check --diff` on a schedule | Report-only drift scan |
| Nix: `nix store verify`, comparing the running system path to the expected closure | Detect deviation of immutable parts |
| File integrity monitoring (AIDE, Tripwire-style tools) | Detect unexpected changes outside CM |
| Configuration benchmarks (CIS Benchmarks, OpenSCAP, Lynis) | Compare against a hardening standard |
| Version reporting to the fleet inventory | Which commit or system closure each robot runs |

A drift fraction metric helps. For $N$ robots with $d$ of them deviating from the desired configuration:

$$\text{drift rate} = \frac{d}{N}$$

Track it over time, and investigate rising values. A persistent nonzero rate on specific robots often indicates unreachable machines, failing convergence, or a human making manual changes.

### Testing Strategy

```mermaid
flowchart TD
    A["Change committed to configuration repository"] --> B["Static checks: lint, syntax, type evaluation"]
    B --> C["Unit tests: catalogs (rspec-puppet), Nix evaluation, role tests"]
    C --> D["Converge in container or VM, then converge again: expect zero changes"]
    D --> E["Hardware-in-the-loop: udev, CAN, kernel parameters, real-time behavior"]
    E --> F["Staged rollout: lab, canary, fleet"]
    F --> G["Post-change health checks and drift report"]
```

| Layer | What it proves |
| --- | --- |
| Static and syntax checks | The code parses and follows conventions |
| Idempotence test (apply twice) | The second run changes nothing |
| Converge from a clean image | The configuration can build a robot from scratch |
| Converge from an old state (N-1) | Upgrades from the previous configuration work |
| Hardware-in-the-loop | Hardware-specific rules, drivers, and timing behave correctly |
| Multi-architecture runs | The same code works on `amd64` and `arm64` |

### Common Pitfalls

1. **Non-idempotent tasks.** Using `shell` or `command` modules without guards, so every run reports changes or repeats side effects.
2. **Two tools managing one resource**, producing a tug of war between them.
3. **Floating versions.** `latest` package states, unpinned collections, or unlocked Nix inputs, so identical code behaves differently over time.
4. **Pushing from an unpinned branch** (or `ansible-pull` tracking `main`), making every merge an immediate fleet-wide change.
5. **Secrets in plain text** in repositories, Nix expressions (and thus the world-readable store), or logs without `no_log`.
6. **Autosigning Puppet certificates for any request**, or distributing a shared SSH key with unrestricted root access to the whole fleet.
7. **Restarting safety-relevant services or changing kernel parameters while the robot is operating.**
8. **Assuming connectivity.** A play that fails or hangs on an offline robot, with no timeout, no retry policy, and no pull alternative.
9. **Running convergence at peak load** and degrading control loops or perception.
10. **Treating the tool's rollback as total.** Nix rolls back the system, not data migrations or microcontroller firmware.
11. **Skipping check mode and staged rollout** because a change "is just configuration."
12. **No record of what each robot applied**, making incident response and audits guesswork.
13. **Excessive cleverness in variables and templates** (deeply nested precedence, heavy Jinja2 logic), making behavior hard to predict.
14. **Letting golden images and CM disagree**, so configuration is applied twice differently or reverts on first run.
15. **Untested role changes on `arm64` or on small devices**, discovered when a package name, memory use, or module differs.

### Hands-On Lab

Goal: define the same robot baseline in Ansible, Puppet, and Nix, compare their behavior, and practice safe rollout.

Prepare two or three Debian or Ubuntu VMs (or containers with systemd) to act as "robots", and one NixOS VM for the Nix part. Use a mix of `amd64` and `arm64` if available.

1. **Define the baseline.** Write down the desired state: packages (`chrony`, `can-utils`), a `chrony.conf` with site NTP servers, a udev rule, a `robot` user in `dialout`, SSH password login disabled, and one sysctl value.
2. **Ansible.** Create the inventory with groups and `host_vars`, implement the baseline as a role, and run it with `--check --diff`, then apply. Run it a second time and confirm zero changes. Change a variable in `host_vars` for one robot and confirm only that robot changes.
3. **Break idempotence on purpose.** Add a task using `shell: echo ... >> /etc/file`, observe that every run reports a change, then fix it with `lineinfile` and confirm.
4. **Ansible pull.** Put the repository in a local Git server (or a bare repo), configure `ansible-pull` with a systemd timer on one VM, push a change, and observe convergence on the next timer.
5. **Puppet.** Install Puppet Server on one VM and agents on the others (or use `puppet apply` standalone). Implement the same baseline as a class with Hiera data per site. Run `puppet agent --test --noop`, then apply. Manually edit `chrony.conf` on a robot and watch the next agent run revert it and report the change.
6. **Compare drift handling.** For Ansible, repeat the manual edit and observe that nothing reverts until the next playbook run. Record the difference in time-to-correct.
7. **Nix.** On the NixOS VM, write the baseline as a module with options, build with `nixos-rebuild build`, activate with `test`, then `switch`. Introduce a deliberately bad change (for example a typo in an option type) and observe the evaluation error before anything changes. Introduce a change that boots but misbehaves, then roll back with `nixos-rebuild switch --rollback` and from the boot menu.
8. **Pin inputs.** Create a flake with a lock file, change the nixpkgs input, and review the diff of what would change before applying.
9. **Secrets.** Store a registry token with Ansible Vault, with hiera-eyaml (or `Sensitive` data), and with sops-nix or agenix. Confirm in each case that the token does not appear in plain text in the repository, in logs, or in the Nix store.
10. **Staged rollout.** Tag one robot as ring 1 and one as ring 2. Roll a harmless change through the rings with health checks between them, and write a gate script that blocks the next ring if the previous one fails.
11. **State gating.** Add a pre-check that refuses to change a robot unless a local status file says `idle`. Flip the file to `moving` and confirm the run skips that robot.
12. **Report.** Have each robot write the configuration revision it applied (Git commit, Puppet environment version, or Nix system path) to a file, and collect them into a simple inventory table. Compare the three tools' reporting effort.
13. **Reflect.** Write a short comparison covering setup effort, rollback behavior, drift handling, offline tolerance, and how you would combine the tools for a real fleet.

**Conclusion**

Configuration management turns a robot's host configuration from folklore into code. Ansible offers an approachable, agentless way to bootstrap, orchestrate, and operate fleets, especially where machines are reachable and changes are staged in batches. Puppet provides continuous, pull-based enforcement with a mature catalog, reporting, and data model, which suits long-lived machines that check in regularly. Nix and NixOS go furthest toward reproducibility and atomic rollback by building the whole system from pinned inputs, at the cost of a steeper learning curve and thinner robotics ecosystem coverage. Whichever tool is chosen, the same disciplines decide whether it helps or hurts: idempotent definitions, one owner per resource, pinned inputs, secrets kept out of repositories and logs, a layered variable model for site and robot differences, staged rollouts gated on robot state, and a clear boundary between configuration management and the image, application, data, and safety layers around it.

**Related Topics**

- Ansible Molecule, `ansible-lint`, and execution environments
- AWX and automation controller platforms for scheduling and RBAC
- Puppet Bolt, PuppetDB queries, and Hiera design
- Chef, Salt, and CFEngine compared with Ansible and Puppet
- Nix flakes, `nixos-generators`, colmena, and deploy-rs
- sops-nix, agenix, and external secret managers (HashiCorp Vault, cloud KMS)
- Guix and other functional package managers
- GitOps for host configuration and signed-commit policies
- Compliance scanning with OpenSCAP and CIS benchmarks
- Terraform and infrastructure provisioning alongside host configuration
- Immutable and image-based alternatives (OSTree, Ubuntu Core, Yocto with A/B updates)
- Drift detection, file integrity monitoring, and fleet inventory reporting