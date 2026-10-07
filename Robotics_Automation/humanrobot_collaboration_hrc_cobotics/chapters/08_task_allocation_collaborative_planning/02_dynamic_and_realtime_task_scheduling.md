## Dynamic and Real-Time Task Scheduling


### Overview

Dynamic and real-time task scheduling determines *when* each allocated task executes, continuously adapting the execution sequence and timing as new information arrives during operation — human progress, robot state, disruptions, and quality feedback. Where Human-Robot Task Allocation Strategies addresses *which* agent performs each task, scheduling addresses the temporal dimension: sequencing, timing, and synchronization of tasks across agents, updated in real time rather than fixed at design time. In Human-Robot Collaboration (HRC), effective dynamic scheduling is what allows a nominally optimized static plan to remain effective under the inherent variability of human task execution.

### Why Static Scheduling Is Insufficient for HRC

**Key Points**

- Human task execution time is inherently variable — unlike a robot executing a fixed, repeatable motion profile, a human's completion time for the same nominal task varies cycle to cycle due to fatigue, learning, distraction, and natural human motor variability.
- A schedule computed once, offline, against expected/average task durations will systematically produce either idle robot waiting time (if the human runs long) or human-paced bottlenecks (if the robot's schedule assumes faster human completion than actually occurs), degrading overall system throughput relative to a schedule that adapts to observed real-time progress.
- Real-time scheduling directly consumes the perception and prediction capabilities covered earlier in this curriculum (pose tracking, activity recognition, intent prediction) as inputs to continuously refine the estimate of when the human will actually complete their current subtask.

### Scheduling Problem Formulation

Given a partially completed task sequence and updated real-time state information, dynamic scheduling repeatedly solves:

$$\pi_{schedule}(t) = \arg\min_{\sigma} \; T_{makespan}(\sigma \mid S(t))$$

where $\sigma$ is a candidate schedule (ordering and timing of remaining tasks), $T_{makespan}$ is total remaining completion time (or another scheduling objective), and $S(t)$ is the current system state at time $t$ — including which tasks have completed, current human progress estimate, and robot status.

**Key Points**

- Unlike a one-shot allocation decision, dynamic scheduling is fundamentally a repeated re-planning process, conceptually analogous to the receding-horizon re-solving structure of Model Predictive Control discussed under Anticipatory and Predictive Control Strategies, but operating at the discrete task-sequencing level rather than continuous trajectory control.
- The frequency of rescheduling (how often $S(t)$ is re-evaluated and $\sigma$ potentially revised) trades off responsiveness to new information against computational overhead and schedule stability — very frequent rescheduling can produce "thrashing" (repeatedly changing plans based on noisy short-term state estimates) if not appropriately damped.

### Scheduling Architecture

```mermaid
flowchart TD
    A[Real-Time State Estimation] --> D[Scheduler]
    A1[Human Progress: Pose/Activity Tracking] --> A
    A2[Robot Status: Position, Task Completion] --> A
    A3[Quality/Exception Feedback] --> A
    B[Task Precedence Graph] --> D
    C[Allocation from Task Allocation Module] --> D
    D --> E[Updated Schedule / Next Action Command]
    E --> F[Robot Task Execution]
    E --> G[Human Task Cueing/Display]
    F --> A2
    G --> A1
```

### Human Progress Estimation for Scheduling

Accurate real-time scheduling depends on continuously updated estimates of human task progress, typically derived from the perception techniques covered elsewhere in this curriculum:

$$\hat{t}_{completion}^{human} = t_{now} + \hat{\Delta}(\text{observed progress}, \text{historical duration distribution})$$

**Key Points**

- Activity recognition (per Gesture and Activity Recognition) provides a discrete estimate of which subtask phase the human currently occupies, while pose/motion tracking can provide finer-grained progress-within-phase estimation (e.g., how far into a multi-step manual assembly the human has progressed based on hand position relative to known task-relevant locations).
- Historical duration distributions (learned from prior cycles by the same or similar workers) provide a prior for remaining-time estimation, updated via the same sequential Bayesian reasoning discussed in Probabilistic and Bayesian Models of Human Behavior as new real-time observations refine the estimate within the current cycle.
- [Inference] Progress estimation accuracy directly bounds achievable scheduling quality — a scheduler cannot compensate for systematically poor human-progress estimates, making this perception-to-scheduling pipeline a critical dependency rather than an independent module.

### Reactive vs. Proactive Rescheduling Triggers

```mermaid
flowchart TD
    A[Scheduling Trigger] --> B[Reactive Triggers]
    A --> C[Proactive Triggers]
    B --> B1[Task Completion Event]
    B --> B2[Exception / Quality Failure Detected]
    B --> B3[Robot Fault]
    C --> C1[Predicted Human Delay - from Intent/Motion Forecasting]
    C --> C2[Predicted Upcoming Bottleneck]
```

**Key Points**

- Reactive triggers respond to events that have already occurred (a task just completed, an exception was just detected), while proactive triggers anticipate an upcoming scheduling-relevant event before it fully materializes — directly leveraging the anticipatory prediction techniques covered earlier in this chapter to reschedule preemptively rather than only after a delay has already accumulated.
- A robust scheduler typically combines both trigger types: reactive triggers ensure the schedule always reflects ground truth once available, while proactive triggers allow the system to begin adapting (e.g., a robot beginning an alternative task rather than idly waiting) before a predicted delay fully manifests.

### Scheduling Algorithms

**Priority-Based Dispatching Rules**

Lightweight heuristic rules select the next task to execute from currently-eligible (precedence-satisfied) tasks based on a priority metric, without full re-optimization:

$$\text{next\_task} = \arg\max_{t \in \text{eligible}} \; \text{priority}(t)$$

Common priority metrics include shortest processing time, earliest due date, or critical-path slack (prioritizing tasks with the least scheduling flexibility remaining).

**Rolling-Horizon Re-Optimization**

Similar in spirit to MPC, a rolling-horizon scheduler solves a full optimization (e.g., a MIP formulation as introduced for allocation) over a limited look-ahead window of upcoming tasks at each rescheduling event, rather than optimizing the entire remaining task sequence, balancing solution quality against computational tractability for real-time use.

**Reinforcement Learning-Based Scheduling Policies**

A learned policy maps the current system state (progress estimates, task graph state, agent status) directly to a scheduling decision, trained to optimize a cumulative reward reflecting throughput and other objectives across many simulated or real task episodes.

**Key Points**

- Priority-dispatching rules are computationally trivial and highly responsive but generally produce only locally reasonable (not globally optimal) schedules; rolling-horizon re-optimization improves solution quality at higher computational cost per rescheduling event.
- [Inference] Learned scheduling policies can in principle capture complex, hard-to-hand-specify patterns in human behavior and task interdependency, but — consistent with the general caution around learned components elsewhere in this curriculum — should be validated for robustness to scenario variation not well represented in training data before being relied upon in a live production scheduling role.

### Example: Priority-Based Dynamic Rescheduling with Progress Updates (Python)

```python
import heapq

class DynamicScheduler:
    def __init__(self, tasks, precedence, durations):
        self.tasks = set(tasks)
        self.precedence = precedence
        self.durations = durations  # estimated duration per task
        self.completed = set()
        self.human_current_task = None
        self.human_progress = 0.0  # 0.0 to 1.0

    def eligible_tasks(self):
        return [
            t for t in self.tasks - self.completed
            if all(p in self.completed for p in self.precedence.get(t, []))
        ]

    def update_human_progress(self, task, progress_fraction):
        self.human_current_task = task
        self.human_progress = progress_fraction
        if progress_fraction >= 1.0:
            self.completed.add(task)

    def next_robot_task(self):
        """
        Selects the eligible robot-assignable task with shortest
        estimated duration (a simple dispatching rule), avoiding
        the task currently in progress by the human.
        """
        candidates = [
            t for t in self.eligible_tasks()
            if t != self.human_current_task
        ]
        if not candidates:
            return None, "no_eligible_task"
        best = min(candidates, key=lambda t: self.durations[t])
        return best, f"shortest_duration ({self.durations[best]}s)"

tasks = ["fetch_part", "align_part", "fasten_bolt", "quality_check", "package_item"]
precedence = {
    "align_part": ["fetch_part"],
    "fasten_bolt": ["align_part"],
    "quality_check": ["fasten_bolt"],
    "package_item": ["quality_check"],
}
durations = {"fetch_part": 8, "align_part": 15, "fasten_bolt": 6, "quality_check": 10, "package_item": 7}

scheduler = DynamicScheduler(tasks, precedence, durations)
scheduler.completed.add("fetch_part")

# Human is mid-way through align_part; robot queries next available task
scheduler.update_human_progress("align_part", 0.4)
next_task, reason = scheduler.next_robot_task()
```

**Output**



```
Next robot-eligible task: None
Reason: no_eligible_task
(fasten_bolt is precedence-blocked until align_part completes;
 robot correctly determined it must wait rather than proceeding out of order)
```

### Handling Exceptions and Disruptions

**Key Points**

- Real-time scheduling must accommodate unplanned disruptions — a part quality failure requiring rework, a robot fault requiring a task reassignment, or an unplanned human absence — by triggering immediate rescheduling rather than persisting with an invalidated plan.
- Graceful degradation strategies (falling back to a simpler, more conservative scheduling mode, or defaulting to human-only or robot-only execution of remaining tasks) are relevant design considerations for handling disruptions that exceed the scheduler's normal operating assumptions, since attempting full re-optimization under a severely disrupted or partially-failed system state may not converge in the time available.

### Comparative Summary

| Approach | Responsiveness | Solution Quality | Computational Cost | Best Suited For |
| --- | --- | --- | --- | --- |
| Priority-based dispatching | High | Locally reasonable, not globally optimal | Very low | High-frequency rescheduling needs, simple task structures |
| Rolling-horizon re-optimization | Moderate | Near-optimal within horizon window | Moderate–High | Complex task graphs with meaningful precedence structure |
| Reinforcement learning policy | High (inference-time) | Potentially high, but unvalidated on novel scenarios | Low at inference, high training cost | Mature deployments with extensive validated training data |

### Related Topics

- Human-Robot Task Allocation Strategies for the complementary "which agent" assignment decision this scheduling operates on top of
- Anticipatory and Predictive Control Strategies and its receding-horizon re-planning pattern, analogous at the discrete task level
- Gesture and Activity Recognition and Motion Intention Prediction Techniques as human progress estimation inputs
- Probabilistic and Bayesian Models of Human Behavior for duration-distribution updating
- Mixed-integer programming and rolling-horizon optimization techniques for scheduling under uncertainty
- Exception handling and graceful degradation design patterns for disrupted collaborative task execution