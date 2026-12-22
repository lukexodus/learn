## Behavior Tree Design Patterns and Pitfalls


### Prerequisites

This reference covers recurring structural solutions (patterns) and recurring mistakes (pitfalls) in behavior tree design. A behavior tree (BT) is a tree of nodes that is *ticked* repeatedly from the root, where each node returns a status. Because every pattern below depends on the same small vocabulary, we first define it, starting with a concrete analogy and then extracting the principles.

**Analogy: an emergency-room triage board.** A nurse scans the board from the top every few minutes. The most urgent cases are listed first, so if one appears, the nurse deals with it and ignores the rest. Routine tasks are handled only when nothing above them needs attention. Each time the nurse rescans, priorities can shift. A BT works the same way: order encodes priority, and re-scanning from the root provides reactivity.

| Term | Definition | Concrete example |
| --- | --- | --- |
| Tick | One evaluation pass from the root downward | A 10 Hz loop calling `tree.tickOnce()` |
| Status | Result a node returns: `SUCCESS`, `FAILURE`, or `RUNNING` | A navigation leaf returns `RUNNING` while driving |
| Sequence | Control node that ticks children left to right and fails at the first failure (logical AND) | `Sequence(IsBatteryOk, Navigate, Grasp)` |
| Fallback (Selector) | Control node that ticks children left to right and succeeds at the first success (logical OR) | `Fallback(Navigate, Recovery)` |
| Parallel | Control node that ticks all children each tick under a success/failure threshold policy | `Parallel(MonitorSafety, Drive)` |
| Decorator | Single-child node that modifies the child's behavior or result | `Retry(3)`, `Timeout(30s)`, `Inverter` |
| Condition | Leaf that reads state and returns `SUCCESS` or `FAILURE` immediately | `IsPathClear` |
| Action | Leaf that performs work, possibly over many ticks | `GraspObject` |
| Memoryless vs. memory | A memoryless control node restarts from its first child every tick. A memory node resumes at the child that was `RUNNING` | `ReactiveSequence` vs. `SequenceWithMemory` |
| Halt | Interrupting a running node so it stops its side effects | Cancel a navigation goal when preempted |
| Blackboard | Shared key-value store for data exchange between nodes | `target_pose`, `battery_level` |

**Key Points**

- A *pattern* here means a reusable arrangement of nodes with a known purpose, a known failure mode, and known trade-offs.
- Most BT bugs are not syntax errors. They come from the interaction of three things: status propagation, memory semantics, and halting.
- Node names and defaults differ across libraries (BehaviorTree.CPP, py_trees, and others) and across major versions. [Unverified] Confirm the memory defaults and node names in the library and version you use.

### Execution Rules That Patterns Depend On

Every pattern below relies on these rules. Misunderstanding any one of them produces most of the pitfalls later in this reference.

1. **Status propagation.** A parent's status is computed from its children's statuses. A sequence returns `RUNNING` if its current child is `RUNNING`. A fallback does the same.
2. **Short-circuiting.** A sequence stops at the first `FAILURE`. A fallback stops at the first `SUCCESS`. Children to the right are not ticked.
3. **Ordering is priority.** Under a memoryless fallback, leftmost children have highest priority.
4. **Reactivity requires re-evaluation.** A condition only protects a running action if it is re-ticked while that action runs. That requires a memoryless parent.
5. **Leaves are non-blocking.** An action starts work on its first tick, returns `RUNNING` while work continues, and finishes with `SUCCESS` or `FAILURE`.
6. **Halting must be safe.** When a running branch is preempted, every running action in it must stop its side effects.

For two children evaluated left to right, with $a, b \in \{\text{true}, \text{false}\}$ for success and failure and ignoring `RUNNING`:

$$\text{Sequence}(a, b) = a \wedge b \qquad \text{Fallback}(a, b) = a \vee b$$

### Pattern Catalogue

Each pattern lists intent, structure, behavior, and trade-offs.

#### Pattern 1: Guarded Action (Precondition Check)

**Intent.** Run an action only while a precondition holds, and stop it when the precondition becomes false.

**Structure.** A memoryless sequence with the condition first.

```mermaid
flowchart TD
    S["Sequence (memoryless)"] --> C["Condition: PathClear"]
    S --> A["Action: Drive"]
```

**Behavior.** On every tick `PathClear` is re-checked. If it fails while `Drive` is running, the sequence fails and `Drive` is halted.

**Trade-offs.** The condition is evaluated every tick, so it must be cheap and side-effect free. With a memory sequence the condition is checked once and the guard is lost (see Pitfall 1).

#### Pattern 2: Priority List (Prioritized Fallback)

**Intent.** Express "do the most important applicable thing" without wiring explicit transitions.

**Structure.** A memoryless fallback whose children are ordered from highest to lowest priority, each child typically a guarded sequence.

```mermaid
flowchart TD
    R["Root: Fallback (memoryless)"] --> P1["Sequence: Safety"]
    R --> P2["Sequence: Fault handling"]
    R --> P3["Sequence: Mission"]
    R --> P4["Action: Idle"]
    P1 --> P1c["Condition: EstopActive"]
    P1 --> P1a["Action: HoldPosition"]
    P2 --> P2c["Condition: FaultDetected"]
    P2 --> P2a["Action: SafeStop"]
    P3 --> P3c["Condition: HasMission"]
    P3 --> P3a["SubTree: ExecuteMission"]
```

**Behavior.** The first branch that does not fail owns the tick. A higher-priority branch becoming active preempts a lower one, and the lower branch's running action is halted.

**Trade-offs.** Priority is implicit in child order, so reordering changes behavior. Document the order and keep the list short at each level. Every branch needs a halt-safe action.

#### Pattern 3: Try, Then Recover

**Intent.** Attempt an action, and on failure run a recovery procedure before retrying.

**Structure.** A fallback whose first child is the action and whose second child is a recovery sequence ending in a retry of the action.

```mermaid
flowchart TD
    F["Fallback"] --> N["Action: Navigate"]
    F --> R["Sequence: Recovery"]
    R --> A1["Action: ClearCostmap"]
    R --> A2["Action: BackUp"]
    R --> A3["Action: Navigate"]
```

**Behavior.** If `Navigate` fails, recovery runs, then navigation is attempted again. If the second `Navigate` also fails, the whole fallback fails and the failure propagates to the parent.

**Trade-offs.** Without a bound, an enclosing retry can loop forever (see Pitfall 8). Combine with a Retry decorator that has a limit, and give the parent a fault branch.

#### Pattern 4: Bounded Retry with Escalation

**Intent.** Retry a flaky action a limited number of times, then escalate to a different strategy or a fault state.

**Structure.**

```xml
<Fallback>
  <RetryUntilSuccessful num_attempts="3">
    <Grasp object="{target}"/>
  </RetryUntilSuccessful>
  <Sequence>
    <ReportFault code="GRASP_FAILED"/>
    <RequestOperatorHelp/>
  </Sequence>
</Fallback>
```

**Behavior.** The decorator re-runs the grasp up to three times. If all attempts fail, the fallback moves to the escalation branch.

**Trade-offs.** [Unverified] Whether the retry decorator re-initializes the child between attempts, and the decorator's exact name (`RetryUntilSuccessful`, `Retry`, `RetryNode`), are library-specific. Verify that the child's internal state is reset on each attempt.

#### Pattern 5: Timeout Wrapper

**Intent.** Convert a stuck action into a `FAILURE` so a surrounding fallback can recover.

**Structure.** A Timeout decorator around the long-running action, inside a fallback with a recovery or fault sibling.

**Behavior.** When the time limit elapses, the decorator halts the child and returns `FAILURE`.

**Trade-offs.** Choose limits from measured durations plus margin, not guesses. Treat the limit as configuration (a blackboard value or port), because the right value varies between robots and environments.

#### Pattern 6: If-Then-Else

**Intent.** Choose one of two branches based on a condition.

**Structure A (fallback idiom).**

```mermaid
flowchart TD
    F["Fallback"] --> S["Sequence"]
    F --> E["Else branch"]
    S --> C["Condition"]
    S --> T["Then branch"]
```

This idiom has a known flaw: if the condition succeeds but the then-branch fails, the fallback also runs the else-branch. A true if-then-else would not.

**Structure B (dedicated node).** Use an `IfThenElse` control node where the library provides one. [Unverified] Availability and exact semantics vary by library and version, so check the documentation.

**Structure C (guard the else explicitly).** Make the branches mutually exclusive.

```xml
<Fallback>
  <Sequence>
    <Condition_X/>
    <ThenBranch/>
  </Sequence>
  <Sequence>
    <Inverter><Condition_X/></Inverter>
    <ElseBranch/>
  </Sequence>
</Fallback>
```

Now the else-branch runs only when the condition is false. Be aware that the condition may change between its two evaluations in a single tick sequence. Reading a snapshot value from the blackboard avoids that inconsistency.

#### Pattern 7: Run-Once (One-Shot) Action

**Intent.** Perform an action exactly once per mission, such as initialization or announcing a start, even though the tree is ticked repeatedly.

**Structure.** Gate the action with a blackboard flag.

```xml
<Fallback>
  <Condition_FlagSet key="{initialized}"/>
  <Sequence>
    <InitializeSensors/>
    <SetBlackboard key="initialized" value="true"/>
  </Sequence>
</Fallback>
```

**Behavior.** The first tick runs initialization and sets the flag. Later ticks see the flag and succeed immediately. Most libraries also provide a dedicated one-shot or `RunOnce` decorator. [Unverified] Names and reset semantics vary.

**Trade-offs.** Flags in the blackboard are hidden state (see Pitfall 11). Define which node owns the flag and when it is cleared.

#### Pattern 8: Subtree Reuse with Ports

**Intent.** Package a repeated behavior as a named, parameterized subtree.

**Structure.** A subtree with inputs and outputs declared as ports, remapped at each use site.

```xml
<BehaviorTree ID="NavigateWithRecovery">
  <Fallback>
    <Navigate goal="{goal}"/>
    <Sequence>
      <ClearCostmap/>
      <Navigate goal="{goal}"/>
    </Sequence>
  </Fallback>
</BehaviorTree>

<BehaviorTree ID="FetchTask">
  <Sequence>
    <SubTree ID="NavigateWithRecovery" goal="{object_pose}"/>
    <Grasp/>
    <SubTree ID="NavigateWithRecovery" goal="{drop_pose}"/>
    <Release/>
  </Sequence>
</BehaviorTree>
```

**Behavior.** The same subtree is used twice with different goals. The subtree sees only its own scoped blackboard plus whatever is remapped in through ports.

**Trade-offs.** Port remapping adds indirection. [Unverified] Scoping and auto-remap rules differ by library, so check whether unmapped keys are isolated or shared.

#### Pattern 9: Monitor in Parallel

**Intent.** Run a continuous monitor alongside a task and abort the task if the monitor fails.

**Structure.** A parallel node with a success threshold requiring the task to succeed and a failure policy that stops on any failure.

```mermaid
flowchart TD
    P["Parallel: task must succeed, any failure aborts"] --> M["Monitor: Sequence (memoryless)"]
    P --> T["Action: LongTask"]
    M --> C["Condition: ConnectionAlive"]
    M --> K["Condition: BatteryOk"]
```

**Behavior.** Each tick evaluates the monitor conditions and advances the task. If a monitor condition fails, the parallel node fails and halts the task.

**Trade-offs.** [Unverified] Parallel success and failure threshold semantics vary widely by library, including how remaining children are halted once the policy resolves. A memoryless sequence with the conditions first often achieves the same result more simply and predictably, so prefer it unless the monitor does real work of its own.

#### Pattern 10: Blackboard Data Flow with Ownership

**Intent.** Pass data between nodes without coupling them, while keeping behavior deterministic.

**Structure.** One writer per key, typed ports, and timestamps for sensor-derived values.

```python
import time

def read_fresh(bb, key, max_age_s=0.5):
    entry = bb.get(key)
    if entry is None:
        return None
    value, stamp = entry
    return value if (time.monotonic() - stamp) <= max_age_s else None

bb = {"obstacle_dist": (1.8, time.monotonic())}
d = read_fresh(bb, "obstacle_dist")
safe = d is not None and d > 0.5      # missing or stale counts as unsafe (fail closed)
```

**Behavior.** A condition that guards motion treats a missing or stale value as unsafe, so a sensor dropout stops the robot rather than leaving it acting on old data.

**Trade-offs.** Freshness thresholds are a tuning decision. Too tight produces spurious stops, and too loose allows stale data.

#### Pattern 11: Event-to-Blackboard Bridge

**Intent.** Let asynchronous events (ROS topics, operator commands) influence a tick-driven tree without blocking it.

**Structure.** A callback writes a timestamped value, or increments a command counter, on the blackboard. A condition leaf reads it.

```python
import threading, time

class Blackboard:
    def __init__(self):
        self._d, self._lock = {}, threading.Lock()
    def set(self, k, v):
        with self._lock:
            self._d[k] = (v, time.monotonic())
    def get(self, k):
        with self._lock:
            return self._d.get(k)

bb = Blackboard()

def on_cancel_request(msg):          # runs in another thread (for example a subscriber callback)
    bb.set("cancel_requested", True)
```

**Behavior.** The tree reads the flag on its next tick. The callback never calls into the tree directly, so ticks stay single-threaded.

**Trade-offs.** Event latency is bounded below by the tick period. A flag that is never cleared causes repeated triggering, so define who resets it. Guard blackboard access with a lock, or use a library that is thread-safe, if callbacks run on other threads.

#### Pattern 12: Hybrid State Machine and Behavior Tree

**Intent.** Combine mode management (a strength of state machines) with task logic (a strength of BTs).

**Structure.** A top-level finite state machine for modes such as `Boot`, `Operating`, `Fault`, and `Shutdown`. A behavior tree runs as the do-activity of the `Operating` state.

```mermaid
stateDiagram-v2
    [*] --> Boot
    Boot --> Operating : self_test_ok
    Boot --> Fault : self_test_failed
    state Operating {
        [*] --> RunTree
        RunTree : behavior tree ticks here
    }
    Operating --> Fault : unrecoverable_error
    Fault --> Boot : reset
    Operating --> Shutdown : shutdown_cmd
```

**Behavior.** The state machine decides *which mode* the robot is in. The tree decides *what to do next* inside that mode. Entering `Operating` starts ticking the tree, and exiting halts it.

**Trade-offs.** [Inference] This split is common in practice because each formalism covers the other's weak spot, but it is a convention and not a requirement. It adds one more component to test and monitor.

#### Pattern 13: Decision Gate Outside the Tree for Heavy Computation

**Intent.** Keep expensive computations (planning, perception inference) out of the tick path.

**Structure.** An action leaf that submits work to a worker thread or service and polls for completion.

```python
from concurrent.futures import ThreadPoolExecutor, Future

_pool = ThreadPoolExecutor(max_workers=1)

class AsyncPlan(Node):
    def __init__(self, name):
        super().__init__(name)
        self.future: Future | None = None

    def tick(self, bb):
        if self.future is None:
            self.future = _pool.submit(plan_path, bb["start"], bb["goal"])
            return Status.RUNNING
        if not self.future.done():
            return Status.RUNNING
        try:
            bb["path"] = self.future.result()
            return Status.SUCCESS
        except Exception:
            return Status.FAILURE
        finally:
            self.future = None

    def halt(self, bb):
        if self.future is not None:
            self.future.cancel()      # cancels only if not yet started
            self.future = None
```

**Behavior.** The first tick starts the work and returns `RUNNING`. Subsequent ticks poll. Halting cancels the future if it has not started.

**Trade-offs.** `Future.cancel()` cannot interrupt a computation that has already begun, so the abandoned result is simply discarded. If the computation has side effects, design it to be cancellable or idempotent.

### Memory Semantics Worked Example

The memoryless versus memory distinction is the single most common source of subtle bugs. Consider the sequence `IsBatteryOk → NavigateToObject → Grasp`.

| Tick | Battery | Memoryless sequence | Sequence with memory |
| --- | --- | --- | --- |
| 1 | 60% | Checks battery (OK), starts navigation, `RUNNING` | Checks battery (OK), starts navigation, `RUNNING` |
| 2 | 60% | Re-checks battery (OK), navigation continues | Resumes navigation directly |
| 3 | 10% | Re-checks battery (fails), halts navigation, `FAILURE` | Resumes navigation, battery never re-checked |

The memoryless version is reactive but re-ticks earlier children each cycle. The memory version avoids re-running finished steps but loses the guard. Choose per node, based on whether earlier children are *guards* (re-check them) or *completed steps* (do not repeat them).

A common mixed design is to keep guards in a memoryless parent and wrap multi-step procedures in a memory sequence:

```mermaid
flowchart TD
    G["ReactiveSequence (memoryless)"] --> C["Condition: IsBatteryOk"]
    G --> P["Sequence with memory: Procedure"]
    P --> A1["Action: NavigateToObject"]
    P --> A2["Action: Grasp"]
    P --> A3["Action: NavigateToDrop"]
    P --> A4["Action: Release"]
```

Here the battery guard is re-checked every tick, while the inner procedure does not restart from `NavigateToObject` after `Grasp` has succeeded.

### Pitfall Catalogue

Each pitfall lists the symptom, the cause, and the remedy.

#### Pitfall 1: Guard Lost to Memory Semantics

- **Symptom.** A precondition becomes false, but the robot keeps executing the action.
- **Cause.** The guard sits in front of a running action under a memory sequence, so it is not re-ticked.
- **Remedy.** Put guards in a memoryless (reactive) parent, as in the mixed design above.

#### Pitfall 2: One-Shot Action Re-Triggered Every Tick

- **Symptom.** A "send message" or "start recording" action fires repeatedly.
- **Cause.** The action is under a memoryless parent that restarts from the first child each tick, and the action returns `SUCCESS` immediately.
- **Remedy.** Gate the action with a blackboard flag (Pattern 7) or place it under a memory sequence.

#### Pitfall 3: Blocking Leaves

- **Symptom.** The tree stops reacting, higher-priority behavior does not preempt, tick-rate monitors show gaps.
- **Cause.** A leaf waits synchronously for an action result, a service response, or heavy computation.
- **Remedy.** Make leaves non-blocking: start work, return `RUNNING`, poll on later ticks (Pattern 13). Do not call blocking service calls inside `tick`.

#### Pitfall 4: Missing or Incomplete Halt

- **Symptom.** After preemption the robot continues to move, a goal remains open, or two commands conflict.
- **Cause.** The action lacks a halt that cancels its side effects.
- **Remedy.** Implement halt for every action: cancel goals, stop motors, release resources. Halting must be safe to call at any time, including when the node is idle. Add halt tests (see Testing).

#### Pitfall 5: Fallback Used as If-Then-Else

- **Symptom.** The else-branch runs even though the condition was true.
- **Cause.** The then-branch failed after the condition succeeded, so the fallback moved on.
- **Remedy.** Use the explicit exclusive form (Pattern 6, Structure C) or a dedicated if-then-else node.

#### Pitfall 6: Conditions with Side Effects

- **Symptom.** Behavior depends on tick rate or on how often a branch is evaluated.
- **Cause.** A condition mutates state, increments counters, or sends messages.
- **Remedy.** Conditions must be pure reads. Move mutation into actions.

#### Pitfall 7: Stale or Missing Blackboard Data

- **Symptom.** The robot acts on an obstacle distance that is seconds old, or a missing key crashes a node.
- **Cause.** Conditions read raw values without timestamps or without handling absent keys.
- **Remedy.** Store timestamps, check freshness, treat missing or stale data as unsafe for conditions that guard motion (Pattern 10).

#### Pitfall 8: Unbounded Retry or Recovery Loops

- **Symptom.** The robot repeats the same failing attempt indefinitely, hiding a persistent fault.
- **Cause.** A retry with no limit, or a recovery that always leads back into the same failing action.
- **Remedy.** Bound retries, add timeouts, and escalate to a fault branch (Pattern 4, Pattern 5). Log every retry.

#### Pitfall 9: Multiple Writers to a Blackboard Key

- **Symptom.** Results change when siblings are reordered, and behavior is hard to reproduce.
- **Cause.** Several nodes write the same key, so the final value depends on tick order.
- **Remedy.** Assign one owner per key. Use separate keys for separate sources and combine them explicitly in a dedicated node.

#### Pitfall 10: Fast Control Loops Inside the Tree

- **Symptom.** Jerky motion, missed deadlines, tick-rate overruns.
- **Cause.** A PID loop or trajectory tracker is implemented as a leaf and driven at the tick rate.
- **Remedy.** Keep high-rate control in controllers. The tree starts, monitors, and cancels skills. Choose a tick rate from the fastest *decision* latency required, commonly in the range of tens of hertz for task-level logic [Inference], and measure it.

#### Pitfall 11: Hidden State in Flags

- **Symptom.** The tree behaves differently on identical inputs depending on history that is not visible in the tree.
- **Cause.** Behavior depends on boolean flags scattered across leaves and the blackboard, forming an implicit state machine.
- **Remedy.** Surface the state as explicit nodes or as a small, documented set of blackboard keys with defined owners and reset points. If the logic is strongly modal, consider a state machine at that level (Pattern 12).

#### Pitfall 12: Unhandled Failure Propagating to the Root

- **Symptom.** The whole tree returns `FAILURE` and the robot stops with no explanation.
- **Cause.** A branch has no recovery or fault fallback.
- **Remedy.** Give every non-trivial branch a defined failure outcome. Place a final catch-all branch at the root that enters a safe state and reports the fault.

#### Pitfall 13: Parallel Node Policy Misunderstood

- **Symptom.** A task is aborted early, or a task continues after the monitor failed.
- **Cause.** The success and failure thresholds do not match the intent, or the library halts remaining children differently than assumed.
- **Remedy.** State the intended policy in plain words first ("fail immediately if any monitor fails; succeed when the task succeeds"), then map it to the library's parameters, and test with scripted inputs. Prefer a memoryless sequence for simple monitoring.

#### Pitfall 14: Status Flapping and Chattering

- **Symptom.** The tree rapidly switches between branches, and actions are started and halted every few ticks.
- **Cause.** A noisy condition crosses its threshold repeatedly, for example a distance at exactly 0.5 m.
- **Remedy.** Add hysteresis (separate enter and exit thresholds), debounce (require N consecutive ticks), or a cooldown decorator. Apply this at the event source where possible.

#### Pitfall 15: Deep and Monolithic Trees

- **Symptom.** Trees that cannot be read on one screen, duplicated branches, changes with unexpected side effects.
- **Cause.** No subtree extraction, copy-paste reuse, no naming conventions.
- **Remedy.** Extract named, parameterized subtrees (Pattern 8). Keep each tree to a size that can be reviewed visually. Use consistent names for nodes and ports.

#### Pitfall 16: Abusing Decorators to Hide Logic

- **Symptom.** Behavior that is hard to trace, with `ForceSuccess` scattered across the tree.
- **Cause.** Decorators used to suppress failures instead of handling them.
- **Remedy.** Use `ForceSuccess` and `ForceFailure` only for a documented reason, such as an optional step. Prefer a fallback with an explicit recovery.

#### Pitfall 17: Assuming Library Semantics Are Universal

- **Symptom.** A tree ported between libraries or versions behaves differently.
- **Cause.** Differences in default memory behavior, status sets, parallel policy, decorator names, and halting rules.
- **Remedy.** Read the semantics documentation for the exact version, and write small conformance tests for the behaviors you depend on (resume-after-running, halt-on-preempt, parallel policy).

#### Pitfall 18: Treating the Tree as the Safety System

- **Symptom.** Safety depends on application-level logic that can be misconfigured, stalled, or blocked.
- **Cause.** Emergency behavior is implemented only as a high-priority tree branch.
- **Remedy.** Keep safety-rated functions (emergency stop, speed and separation monitoring) in dedicated safety hardware or a certified layer. The tree may react to safety events, but it must not be the only barrier.

### Anti-Patterns in Structure

| Anti-pattern | Description | Better alternative |
| --- | --- | --- |
| God tree | One large tree with every behavior inline | Subtrees with ports, grouped by function |
| Flag soup | Many boolean blackboard keys encode hidden modes | Explicit state machine for modes, or named subtrees |
| Polling soup | Every leaf polls its own topic or service | Event-to-blackboard bridge with timestamps (Pattern 11) |
| Retry everywhere | Retry decorators wrapped around everything | Retry only where failure is transient, with bounds and escalation |
| Condition duplication | The same condition copied into many branches | Hoist the condition to a common parent guard |
| Magic numbers | Thresholds and timeouts embedded in leaf code | Ports or configuration, documented with units |
| Silent failure | Branch fails with no logging or recovery | Log failure reason on the blackboard and route to a fault branch |

### Debugging Strategy

**Systematic procedure when the robot does something unexpected:**

1. **Identify the running leaf.** Which node was `RUNNING` at the moment of the fault?
2. **Identify the last preemption.** Which condition or higher-priority branch caused the most recent halt?
3. **Inspect the blackboard at that tick.** Were values fresh? Were any missing?
4. **Check memory semantics.** Is any guard sitting under a memory node?
5. **Check halt behavior.** Did every preempted action cancel its side effects?
6. **Check for flapping.** Are any nodes changing status on consecutive ticks?
7. **Replay.** Re-run the recorded blackboard inputs offline.

**Instrumentation to add early:**

- A logger recording every node status transition with a timestamp and tick number.
- A blackboard snapshot written alongside each tick log.
- Live visualization of node statuses (for example Groot for BehaviorTree.CPP, or tree displays in py_trees). Check the current tooling documentation.

**Example: status-transition logger (Python).**

```python
import time

class LoggedNode(Node):
    """Wrap any node to log its status changes."""
    def __init__(self, inner: Node):
        super().__init__(inner.name)
        self.inner = inner
        self.last = None

    def tick(self, bb):
        status = self.inner.tick(bb)
        if status != self.last:
            print(f"{time.monotonic():.3f} {self.name}: {self.last} -> {status}")
            self.last = status
        return status

    def halt(self, bb):
        print(f"{time.monotonic():.3f} {self.name}: HALT")
        self.inner.halt(bb)
        self.last = None
```

Wrapping nodes this way adds overhead per tick, so use it for debugging or disable it in production builds if timing is tight.

### Testing Patterns and Pitfalls

**Unit-test leaves** with a fake blackboard and a fake clock. Assert both the returned status and the side effects.

**Test preemption and halting explicitly.** The following test checks that a precondition change halts the running action and starts the fallback branch. It uses the minimal `Node`, `Sequence`, `Fallback`, `Condition`, and `TimedAction` classes from a typical teaching implementation.

```python
def test_precondition_loss_halts_action():
    bb = Blackboard(battery=60)
    action = TimedAction("Navigate", 5)
    tree = Fallback("Root", [
        Sequence("Fetch", [
            Condition("IsBatteryOk", lambda b: b["battery"] > 20),
            action,
        ]),
        Sequence("Recharge", [TimedAction("Dock", 2)]),
    ])
    assert tree.tick(bb) == Status.RUNNING
    assert action.started is True

    bb["battery"] = 10
    assert tree.tick(bb) == Status.RUNNING
    assert action.started is False            # halted on preemption
    assert tree.running_index == 1            # recharge branch owns the tick
```

**Further test layers:**

- **Resume tests.** Verify that memory nodes resume at the right child and that memoryless nodes restart.
- **Halt-anywhere tests.** Halt every action at every phase (before start, mid-run, just before completion) and assert clean restart.
- **Flapping tests.** Feed a noisy signal around a threshold and assert that the branch does not toggle faster than allowed.
- **Fault injection in simulation.** Inject blocked paths, sensor dropouts, and delayed action results.
- **Property checks.** Randomize blackboard values and assert invariants such as "no motion action is running while `estop` is set."
- **Static checks.** Verify that ports are wired and typed, subtree references resolve, and every action implements halt.
- **Library conformance tests.** Pin down the semantics you depend on, so an upgrade that changes a default is caught.

### Pattern Selection Guide

| Need | Pattern | Watch for |
| --- | --- | --- |
| Stop an action when a condition fails | Guarded action | Memory semantics (Pitfall 1) |
| Express "most important applicable thing" | Priority list | Child order, halt safety |
| Handle transient failure | Try then recover, bounded retry | Unbounded loops (Pitfall 8) |
| Detect a stuck action | Timeout wrapper | Limits from measurements |
| Choose between two branches | Explicit exclusive if-then-else | Fallback misuse (Pitfall 5) |
| Do something once | Run-once with flag | Hidden state (Pitfall 11) |
| Reuse behavior | Subtree with ports | Scoping rules |
| Watch while working | Memoryless sequence or parallel | Parallel policy (Pitfall 13) |
| Share data safely | Blackboard with ownership and timestamps | Staleness, multiple writers |
| Handle asynchronous events | Event-to-blackboard bridge | Thread safety, flag reset |
| Manage system modes | Hybrid state machine and BT | Extra component to test |
| Heavy computation | Asynchronous action leaf | Cancellation limits |

### Design Checklist

| Check | Question |
| --- | --- |
| Priority | Are the highest-priority branches leftmost under a memoryless fallback? |
| Guards | Are all guards under memoryless parents so they are re-checked? |
| Memory | Is each control node's memory choice deliberate and documented? |
| Non-blocking | Does every leaf return quickly, using `RUNNING` for long work? |
| Halting | Does every action cancel its side effects when halted, from any phase? |
| Failure | Does every branch have a recovery, a bounded retry, or a fault outcome? |
| Bounds | Do all retries and recoveries have limits and timeouts? |
| Data | Does each blackboard key have one owner, a type, and a freshness policy? |
| Conditions | Are conditions free of side effects and cheap to evaluate? |
| Chattering | Are noisy thresholds protected by hysteresis or debounce? |
| Reuse | Are repeated patterns extracted as parameterized subtrees? |
| Safety | Are safety-rated functions independent of the tree? |
| Observability | Are status transitions logged with timestamps and visualized? |
| Portability | Are library-specific semantics identified and covered by tests? |

**Conclusion**

Behavior tree quality comes from a small number of structural choices made correctly: ordering that encodes priority, memoryless parents for guards, memory nodes for multi-step procedures, non-blocking leaves, and halt-safe actions. The recurring patterns (guarded action, priority list, try-then-recover, bounded retry, timeout, exclusive if-then-else, run-once, reusable subtrees, monitor, owned blackboard data, event bridge, hybrid with a state machine, asynchronous heavy work) each solve a specific problem and each carry a specific failure mode. Most pitfalls trace back to the same causes: lost guards, hidden state, blocking calls, missing halts, unbounded recovery, and assumptions about library semantics. Build observability in early, test preemption and halting directly, keep safety-rated functions outside the tree, and confirm the semantics of your chosen library and version.

**Related Topics**

- Behavior tree fundamentals: node types, statuses, and execution model
- Reactive sequences, sequences with memory, and parallel policies across libraries
- Hybrid FSM and BT architectures
- Blackboard scoping and port remapping
- Nav2 behavior trees and recovery design
- Behavior tree visualization, logging, and replay tooling
- Formal verification and static analysis of behavior trees
- Task planning (HTN, PDDL) feeding behavior trees
- Fault detection, isolation, and recovery (FDIR) design
- Functional safety and safety-rated supervision