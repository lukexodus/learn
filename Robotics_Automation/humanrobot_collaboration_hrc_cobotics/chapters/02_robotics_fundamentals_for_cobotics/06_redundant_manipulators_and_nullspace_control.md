## Redundant Manipulators and Null-Space Control

### Overview

A kinematically redundant manipulator has more independently actuated degrees of freedom than the minimum required to achieve a given task-space objective — typically more than 6 DOF for a general 3D positioning-and-orientation task. This surplus freedom creates a **null space**: a set of joint motions that produce no change in end-effector pose. Null-space control exploits this surplus to pursue secondary objectives — obstacle avoidance, singularity avoidance, joint-limit avoidance, or human-aware repositioning — simultaneously with the primary task, making redundancy a particularly valuable property for collaborative robot design.

### Mathematical Foundation

For a redundant manipulator with $n$ joints performing an $m$-dimensional task ($n > m$; typically $m = 6$ for full pose control), the differential kinematics relationship is:

$$\dot{x} = J(q)\dot{q}$$

where $J(q)$ is the $m \times n$ Jacobian. Because $J(q)$ is not square, it is not directly invertible; instead, the **Moore-Penrose pseudoinverse** $J^+$ provides the minimum-norm solution for joint velocities achieving a desired task-space velocity $\dot{x}$:

$$\dot{q} = J^+(q)\dot{x} + \left(I - J^+(q)J(q)\right)\dot{q}_0$$

This equation has two terms:

- $J^+(q)\dot{x}$: the **particular solution**, the minimum-norm joint velocity that achieves the desired task-space motion.
- $\left(I - J^+(q)J(q)\right)\dot{q}_0$: the **homogeneous (null-space) solution**, where $\left(I - J^+J\right)$ is the **null-space projector** and $\dot{q}_0$ is an arbitrary joint velocity vector representing the secondary objective. Because the projector maps any $\dot{q}_0$ into the null space of $J$, this term produces joint motion with **zero effect on end-effector velocity** — the robot's "elbow" (or other internal configuration) moves while the task-space pose remains unaffected.

### Degree of Redundancy

The **degree of redundancy** equals $n - m$. A standard 7-DOF collaborative arm performing a full 6-DOF pose task has one degree of redundancy — commonly described as a one-parameter family of configurations (often visualized as elbow rotation about the shoulder-to-wrist axis, the "self-motion manifold" or "cone of redundancy") achieving any given end-effector pose. Manipulators with greater DOF-to-task-dimension ratios (e.g., dual-arm systems treated as a single combined kinematic chain, or snake-like hyper-redundant manipulators) possess correspondingly larger null spaces and more secondary objectives that can be pursued simultaneously.

### Secondary Objectives Exploiting the Null Space

Null-space control formulates secondary objectives as gradients of a scalar cost function $H(q)$, typically implemented as:

$$\dot{q}_0 = k \, \nabla H(q)$$

where $k$ is a gain and $\nabla H(q)$ points in the direction that increases (or decreases, with sign convention) the objective. Common secondary objectives include:

- **Joint-limit avoidance**: $H(q)$ penalizes joint configurations near their mechanical limits, biasing the arm toward the center of its joint ranges when task execution allows, reducing the likelihood of hitting a joint limit during subsequent motion.
- **Singularity avoidance**: $H(q)$ (often a manipulability measure derived from the Jacobian's determinant or condition number) is maximized to keep the arm away from configurations where dexterity degrades.
- **Obstacle avoidance**: $H(q)$ penalizes proximity between non-end-effector links (e.g., the elbow or forearm) and known or sensed obstacles, allowing the arm to "dodge" obstacles with its body while the end-effector continues along the primary task trajectory.
- **Human-aware elbow repositioning**: A collaborative-specific application of obstacle avoidance, where the "obstacle" being avoided is a dynamically tracked human position — the arm's elbow or forearm links are biased away from the human's location without altering the end-effector's task-space motion, directly improving physical safety margins without task interruption.
- **Torque/energy minimization**: $H(q)$ can be formulated to minimize joint torque or actuator effort, reducing energy consumption or mechanical wear for a given task trajectory.

### Diagram: Null-Space Motion Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="Helvetica, Arial, sans-serif">
<text x="350" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Null-Space Elbow Motion, Fixed End-Effector Pose (svg_diagram)</text>


<text x="175" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="`#2980b9`">Configuration A</text>

<circle cx="175" cy="330" r="6" fill="#333" />

<line x1="175" y1="330" x2="130" y2="220" stroke="`#2980b9`" stroke-width="5" />

<circle cx="130" cy="220" r="6" fill="`#2980b9`" />

<line x1="130" y1="220" x2="230" y2="150" stroke="`#2980b9`" stroke-width="5" />

<circle cx="230" cy="150" r="7" fill="`#c0392b`" />

<text x="230" y="135" text-anchor="middle" font-size="10" fill="`#c0392b`">End-effector</text>



<text x="530" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="`#27ae60`">Configuration B</text>

<circle cx="530" cy="330" r="6" fill="#333" />

<line x1="530" y1="330" x2="590" y2="240" stroke="`#27ae60`" stroke-width="5" />

<circle cx="590" cy="240" r="6" fill="`#27ae60`" />

<line x1="590" y1="240" x2="585" y2="150" stroke="`#27ae60`" stroke-width="5" />

<circle cx="585" cy="150" r="7" fill="`#c0392b`" />

<text x="585" y="135" text-anchor="middle" font-size="10" fill="`#c0392b`">Same pose</text>

<text x="350" y="200" text-anchor="middle" font-size="13" fill="#333">Elbow repositioned</text>

<text x="350" y="218" text-anchor="middle" font-size="13" fill="#333">(e.g., away from human)</text>

<line x1="270" y1="205" x2="480" y2="205" stroke="#333" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#arr4)" />

<text x="350" y="360" text-anchor="middle" font-size="11" fill="#666">Same base position and end-effector pose; different elbow configuration</text>

</svg>

### Task-Priority Control

When multiple secondary objectives (or multiple task levels of differing priority) must be managed simultaneously, **task-priority frameworks** extend the basic null-space approach hierarchically: a primary task is achieved exactly, a secondary task is achieved as well as possible within the primary task's null space, a tertiary task within the combined null space of the first two, and so on. This is formalized via successive null-space projections:

$$\dot{q} = J_1^+ \dot{x}_1 + N_1\left(J_2 N_1\right)^+\left(\dot{x}_2 - J_2 J_1^+ \dot{x}_1\right) + \cdots$$

where $N_1 = I - J_1^+ J_1$ is the null-space projector of the primary task. [Inference] This hierarchical structure is particularly relevant to collaborative humanoid and dual-arm platforms, where whole-body control must simultaneously satisfy balance, end-effector task, and collision-avoidance objectives at different priority levels.

### Practical Relevance to Collaborative Robotics

- **Physical safety without task disruption**: Null-space human-avoidance is one of the few mechanisms allowing a robot to actively increase physical separation from a nearby human without interrupting or slowing the primary task — a capability unavailable to non-redundant (6-DOF) arms, which have no spare freedom to reposition their body independent of the end-effector path.
- **Hardware implication**: This capability is a direct argument for selecting 7-DOF (or higher) collaborative arms — such as the KUKA LBR iiwa — over standard 6-DOF designs specifically for applications with significant human proximity, at the cost of increased control complexity and typically higher unit cost.
- **Interaction with hand-guiding**: During hand-guided teaching, an operator can sometimes directly manipulate the null-space configuration (e.g., manually rotating the elbow) independent of the taught end-effector path, giving the operator intuitive control over both the task trajectory and the arm's posture during teaching.

### Key Points

- Redundant manipulators (more DOF than the task strictly requires) possess a null space — joint motions producing zero end-effector pose change — computed via the Jacobian pseudoinverse and its associated null-space projector.
- The null space enables simultaneous pursuit of secondary objectives (joint-limit avoidance, singularity avoidance, obstacle/human avoidance, torque minimization) without disrupting the primary task-space trajectory.
- Human-aware elbow repositioning is a collaborative-specific application of null-space control, allowing the robot to increase physical separation from a human using body links other than the end-effector, without slowing or altering the task itself.
- Task-priority control extends single-objective null-space control into a hierarchical framework managing multiple simultaneous objectives, particularly relevant to whole-body control of redundant and humanoid collaborative platforms.

### Related Topics

- Forward and Inverse Kinematics
- Degrees of Freedom and Workspace Analysis
- Trajectory Generation and Motion Planning Basics
- KUKA LBR iiwa and Sensitive Robotics
- Bipedal Locomotion and Whole-Body Control
- Dual-Arm and Bimanual Collaborative Manipulation