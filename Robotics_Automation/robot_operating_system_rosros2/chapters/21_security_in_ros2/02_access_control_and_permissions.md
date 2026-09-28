## Access Control and Permissions

### Overview

Access Control and Permissions within SROS2 governs precisely which topics, services, and actions a given authenticated node identity is authorized to publish, subscribe to, call, or provide. Where authentication answers "who is this participant," access control answers "what is this participant allowed to do" — enforced by the DDS Security **Access Control Plugin** evaluating XML permission files against every attempted publish/subscribe/call operation.

### Key Points

- Access control operates on **XML permission documents**, one per security identity (enclave), each signed by the Permissions CA established when the keystore was created.
- Permissions default to **deny**: any topic, service, or action not explicitly listed in an `<allow_rule>` is inaccessible to that identity, enforcing least-privilege by construction.
- Rules are scoped by **domain ID** and can independently grant `publish`, `subscribe`, `relay` (for topics), or `call`/`reply` (for services/actions) permissions.
- Permission files have a **validity window** (`not_before`/`not_after`), enabling time-bounded credentials that automatically expire.

### Access Control Enforcement Flow

```mermaid
flowchart TD
    A[Node attempts to publish/subscribe/call] --> B[DDS Security Access Control Plugin]
    B --> C{Matches an allow_rule in this identity's Permissions File?}
    C -->|Yes| D[Operation Permitted]
    C -->|No| E[Operation Denied - logged if logging plugin enabled]
    F[Permissions File] -->|loaded at participant startup| B
    G[Governance File] -->|domain-wide defaults & protection kinds| B
```

### Permission File Structure

Each grant is scoped to a specific subject (identity), with a validity window and an ordered set of allow rules followed by a default action:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<dds>
  <permissions>
    <grant name="robot1_driver">
      <subject_name>CN=/robot1/driver_node</subject_name>
      <validity>
        <not_before>2026-01-01T00:00:00</not_before>
        <not_after>2027-01-01T00:00:00</not_after>
      </validity>

      <allow_rule>
        <domains><id>0</id></domains>
        <publish>
          <topics>
            <topic>rt/robot1/odom</topic>
            <topic>rt/robot1/battery_state</topic>
          </topics>
        </publish>
        <subscribe>
          <topics>
            <topic>rt/robot1/cmd_vel</topic>
          </topics>
        </subscribe>
      </allow_rule>

      <allow_rule>
        <domains><id>0</id></domains>
        <reply>
          <services>
            <service>rq/robot1/set_parametersRequest</service>
          </services>
        </reply>
      </allow_rule>

      <default>DENY</default>
    </grant>
  </permissions>
</dds>
```

| Element | Purpose |
| --- | --- |
| `<subject_name>` | The identity (matching the certificate's Common Name) this grant applies to |
| `<validity>` | Time window during which this permission set is valid |
| `<allow_rule>` | One block of permitted operations, scoped to specific domain(s) |
| `<publish>` / `<subscribe>` | Topic-level permission for publishing or subscribing |
| `<call>` / `<reply>` | Service/action-level permission for calling or replying |
| `<default>` | Fallback action (`ALLOW` or `DENY`) for anything not matched by an `allow_rule` — `DENY` is the security-appropriate default |

### Topic Naming in Permission Rules

Permission rules operate on the underlying **DDS/RTPS topic names**, which differ from the ROS 2 topic names seen at the application level due to ROS 2's internal name-mangling convention:

| ROS 2 Concept | RTPS Topic Name Pattern |
| --- | --- |
| Topic `/robot1/cmd_vel` | `rt/robot1/cmd_vel` |
| Service request `/robot1/set_parameters` | `rq/robot1/set_parametersRequest` |
| Service reply `/robot1/set_parameters` | `rr/robot1/set_parametersReply` |
| Action (composed of multiple underlying services/topics) | Multiple `rq`/`rr`/`rt` entries per action, following its internal topic/service decomposition |

A common source of misconfiguration is writing permission rules using the ROS-level name (`/robot1/cmd_vel`) rather than the RTPS-prefixed form (`rt/robot1/cmd_vel`), which the access control plugin will not match.

### Generating Permissions via `sros2` Tooling

Rather than hand-authoring XML from scratch, permissions are commonly generated from a machine-readable policy describing a node's actual topic/service usage:

```bash
# Generate a policy XML by introspecting a running system's topic graph
ros2 security generate_policy policy.xml

# Create a signed permissions file for a specific identity from the policy
ros2 security create_permission ~/sros2_keystore /robot1/driver_node policy.xml
```

`generate_policy` inspects the currently running ROS graph and produces a starting-point policy capturing observed publish/subscribe/service usage, which is then typically reviewed and tightened manually before being converted into signed permission files — since blindly trusting auto-generated permissions from an observation window may over-grant access to topics used only transiently during that observation.

### Wildcard and Pattern Matching

Topic expressions in both governance and permission files support wildcard patterns, useful for granting access to a namespaced set of topics without enumerating each individually:

```xml
<topics>
  <topic>rt/robot1/*</topic>
</topics>
```

[Inference] Broad wildcard grants (e.g. `rt/robot1/*`) trade configuration convenience against precision of least-privilege enforcement — a compromised or misbehaving node within that wildcard's scope gains access to every matching topic rather than only the specific ones it legitimately needs, so tighter, explicitly enumerated topic lists are generally preferable for genuinely security-sensitive deployments.

### Domain-Scoped Rules

Allow rules are scoped to specific domain IDs, meaning a single permissions file can define different allowed operations depending on which DDS domain the identity is currently participating in — relevant in deployments using multiple domain IDs for isolation (see Distributed Discovery Across Networks) combined with security enforcement:

```xml
<allow_rule>
  <domains><id>0</id></domains>
  <publish><topics><topic>rt/robot1/odom</topic></topics></publish>
</allow_rule>
<allow_rule>
  <domains><id>1</id></domains>
  <publish><topics><topic>rt/robot1/diagnostics</topic></topics></publish>
</allow_rule>
```

### Access Control for Actions

Since ROS 2 actions are implemented internally as a composition of services (goal, cancel, result) and topics (feedback, status), granting access to an action requires permitting each of its constituent underlying interfaces individually — there is no single "action" permission primitive at the DDS Security layer.

```mermaid
flowchart TD
    A[ROS 2 Action: NavigateToPose] --> B[rq/.../_action/send_goalRequest]
    A --> C[rr/.../_action/send_goalReply]
    A --> D[rq/.../_action/cancel_goalRequest]
    A --> E[rr/.../_action/cancel_goalReply]
    A --> F[rq/.../_action/get_resultRequest]
    A --> G[rr/.../_action/get_resultReply]
    A --> H[rt/.../_action/feedback]
    A --> I[rt/.../_action/status]
```

Each of these must appear in the appropriate `<call>`/`<reply>`/`<publish>`/`<subscribe>` sections for both the action client's and action server's respective permission files.

### Testing and Validating Permissions

```bash
# Run with Enforce strategy to surface any access denials explicitly
export ROS_SECURITY_STRATEGY=Enforce
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_KEYSTORE=~/sros2_keystore

ros2 run my_robot_pkg driver_node
# Check console/DDS security logs for "not permitted" or similar denial messages
```

Access denials are typically surfaced as security plugin log output (verbosity depends on the underlying DDS implementation's logging configuration) rather than as ROS-level error messages, so validating a new permission set generally requires exercising every expected communication path while monitoring for denial events.

### Common Issues

- **Legitimate topic access denied unexpectedly**: almost always a topic-name mismatch — verify the RTPS-mangled name (`rt/`, `rq/`, `rr/` prefixes) in the permission file exactly matches what the middleware actually uses, not the ROS-level topic name.
- **Action communication partially works, partially fails**: one or more of the action's underlying service/topic components missing from the permission file — actions require all constituent interfaces to be individually allow-listed.
- **Permission file rejected at load time**: expired `<validity>` window, or the file's signature doesn't validate against the expected Permissions CA (e.g. generated with a different or stale keystore).
- **Over-broad wildcard grants discovered during a security review**: tighten `rt/robot1/*`-style rules to explicit topic enumeration once the actual required topic set is known and stable.
- **Auto-generated policy missing a legitimately-used topic**: `generate_policy` only captures topics active during its observation window; verify all code paths (including error/recovery paths) were exercised before generating the policy, or manually add missing entries.

**Related Topics**

- SROS2 Security Concepts and the broader DDS Security plugin architecture
- Governance file configuration and domain-wide protection kind defaults
- Keystore management, certificate generation, and identity lifecycle
- ROS 2 action internals (service/topic decomposition) relevant to permission scoping
- Security auditing and logging plugin configuration for access denial monitoring