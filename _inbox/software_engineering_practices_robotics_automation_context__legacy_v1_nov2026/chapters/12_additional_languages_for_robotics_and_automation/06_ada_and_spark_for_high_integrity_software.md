## Ada and SPARK for High Integrity Software


### Overview

**Ada** is a statically typed, compiled language designed from the outset for reliability, long-lived maintainability, and embedded real-time systems. **SPARK** is a formally analyzable subset of Ada, together with a toolset (GNATprove) that can mathematically prove properties of programs, such as the absence of runtime errors and conformance to contracts, before the code is ever executed.

Both are used in domains where failure is unacceptable: avionics, railway signalling, space systems, defense, automotive, medical devices, and industrial safety controllers. For robotics and automation they fit safety controllers, motion supervisors, protective-stop logic, safety-rated drive firmware, and fault-managed communication stacks.

**Key Points**

- Ada provides strong typing, range-constrained types, built-in concurrency (tasks and protected objects), and runtime checks that turn many silent defects into detected faults.
- SPARK removes features that defeat static reasoning (for example unrestricted aliasing and exceptions handling in the analyzed code) and adds contracts (preconditions, postconditions, invariants, data-flow annotations) that the prover can check.
- Proof complements testing: it can show that a property holds for all inputs, while testing shows behavior for selected inputs. The two are used together.
- Proof results are only as good as the specification, assumptions, and the tool versions used; a proved property is not automatically a proven safety requirement.
- Tool names, editions, licensing, language revisions (Ada 2012, Ada 2022), and standards coverage change over time. Statements marked [Verify current status] should be checked against vendor documentation.

### Language Lineage and Standards

| Revision | Notable additions |
| --- | --- |
| Ada 83 | Original ANSI/MIL-STD-1815A language: packages, tasking, strong typing |
| Ada 95 | Object orientation, protected objects, hierarchical libraries |
| Ada 2005 | Interfaces, Ravenscar profile inclusion, containers library |
| Ada 2012 | Contract-based programming: `Pre`, `Post`, `Type_Invariant`, `Static_Predicate`, `Dynamic_Predicate`, expression functions, quantified expressions |
| Ada 2022 | Parallel constructs, `'Image` improvements, delta aggregates, and other refinements; compiler support varies [Verify current status] |

Ada is an ISO/IEC standard (ISO/IEC 8652), and SPARK's language rules are documented in the SPARK Reference Manual. The existence of a formal language standard is a practical advantage in safety assessment, because verification and compiler-qualification evidence can be traced to a stable specification.

### Ada Fundamentals

#### Program Structure

Ada programs are organized into **packages** with a separate specification (interface) and body (implementation).

```ada
--  motor_limits.ads  (specification)
package Motor_Limits is

   type Millimeters_Per_Second is range -2_000 .. 2_000;

   Max_Speed : constant Millimeters_Per_Second := 1_500;

   function Clamp (Requested : Millimeters_Per_Second)
      return Millimeters_Per_Second;

end Motor_Limits;
```

```ada
--  motor_limits.adb  (body)
package body Motor_Limits is

   function Clamp (Requested : Millimeters_Per_Second)
      return Millimeters_Per_Second is
   begin
      if Requested > Max_Speed then
         return Max_Speed;
      elsif Requested < -Max_Speed then
         return -Max_Speed;
      else
         return Requested;
      end if;
   end Clamp;

end Motor_Limits;
```

```ada
--  main.adb
with Ada.Text_IO;
with Motor_Limits; use Motor_Limits;

procedure Main is
   Cmd : constant Millimeters_Per_Second := 1_800;
begin
   Ada.Text_IO.Put_Line (Millimeters_Per_Second'Image (Clamp (Cmd)));
end Main;
```

Ada is case-insensitive, uses `:=` for assignment and `=` for comparison, and ends blocks with explicit `end` markers, which reduces dangling-block ambiguity.

#### Strong Typing and Constrained Types

Ada distinguishes types that are structurally identical but semantically different. This prevents unit and domain mix-ups at compile time.

```ada
type Meters  is new Float;
type Seconds is new Float;

D : Meters  := 10.0;
T : Seconds := 2.0;
--  V : Float := D / T;   -- compile error: mixed types without an explicit conversion
```

Range constraints make valid domains explicit and checked:

```ada
subtype Percent       is Integer range 0 .. 100;
subtype Joint_Angle   is Float   range -180.0 .. 180.0;
type    Joint_Index   is range 1 .. 6;

Angles : array (Joint_Index) of Joint_Angle := (others => 0.0);
```

Assigning an out-of-range value raises `Constraint_Error` at runtime (if checks are enabled) or is flagged as unprovable or provably safe by SPARK analysis.

Modular types provide defined wraparound arithmetic, useful for counters and protocol fields:

```ada
type Sequence_Number is mod 2**16;   -- arithmetic wraps modulo 65536
```

Fixed-point and decimal types support deterministic numerics without floating point:

```ada
Delta_Rad : constant := 2.0**(-15);
type Radians_Fixed is delta Delta_Rad range -4.0 .. 4.0;
```

#### Records, Discriminants, and Variant Records

```ada
type Sensor_Kind is (Lidar, Encoder, Imu);

type Reading (Kind : Sensor_Kind := Encoder) is record
   Timestamp_Ms : Natural;
   case Kind is
      when Lidar   => Range_Mm : Natural;
      when Encoder => Ticks    : Integer;
      when Imu     => Accel_Mg : Integer;
   end case;
end record;
```

Accessing a field that does not belong to the current variant is a detected error, and SPARK proves such accesses correct or rejects them.

#### Arrays and Attributes

Ada arrays carry bounds, and attributes such as `'First`, `'Last`, `'Range`, and `'Length` remove the need for magic loop limits:

```ada
type Scan is array (Positive range <>) of Natural;

function Nearest (S : Scan) return Natural is
   Best : Natural := Natural'Last;
begin
   for I in S'Range loop
      if S (I) < Best then
         Best := S (I);
      end if;
   end loop;
   return Best;
end Nearest;
```

#### Runtime Checks

Ada's default checks include range, index, division by zero, overflow, discriminant, and access checks. They can be suppressed (`pragma Suppress`, `-gnatp`) for performance, but doing so removes protection unless the properties have been proved statically. A common high-integrity practice is to keep checks enabled in certified builds, or to prove their absence with SPARK and only then justify disabling them [policy is project-specific].

#### Exceptions

Ada has exceptions, but real-time and high-integrity profiles often restrict or forbid them (for example the `No_Exception_Propagation` restriction, or the GNAT "light" and "embedded" runtimes). In SPARK, exceptions raised as normal control flow are not allowed in analyzed code; the goal is to prove that runtime-check exceptions never occur.

### Concurrency and Real-Time Features

Ada includes tasking in the language, so concurrent designs do not depend on an external threading library.

#### Tasks and Protected Objects

```ada
package Shared_State is

   protected type Latest_Range is
      procedure Set (Value : Natural);
      function  Get return Natural;
   private
      Current : Natural := Natural'Last;
   end Latest_Range;

end Shared_State;

package body Shared_State is

   protected body Latest_Range is
      procedure Set (Value : Natural) is
      begin
         Current := Value;
      end Set;

      function Get return Natural is
      begin
         return Current;
      end Get;
   end Latest_Range;

end Shared_State;
```

A **protected object** provides mutual exclusion by construction; its procedures get exclusive access, its functions get concurrent read access, and its entries add barrier-based blocking. There is no way to touch the private data without going through the protected operations.

#### Periodic Task with Absolute Delays

```ada
with Ada.Real_Time; use Ada.Real_Time;

task Control_Loop with Priority => 10;

task body Control_Loop is
   Period : constant Time_Span := Milliseconds (10);
   Next   : Time := Clock;
begin
   loop
      --  read sensors, compute control output, write actuators
      Next := Next + Period;
      delay until Next;          -- absolute deadline avoids cumulative drift
   end loop;
end Control_Loop;
```

`delay until` schedules against an absolute time, so execution time variation does not accumulate as drift. Achieved jitter still depends on the runtime, kernel, and hardware and must be measured.

#### The Ravenscar and Jorvik Profiles

| Profile | Purpose | Key restrictions |
| --- | --- | --- |
| **Ravenscar** | Deterministic, analyzable tasking for high-integrity systems | Static set of tasks, no dynamic priorities, no task entries with multiple callers, single protected entry barrier, no `select` with timing alternatives |
| **Jorvik** | Relaxed Ravenscar (introduced with Ada 2022) | Permits more flexibility (for example multiple entries in protected objects) while keeping analyzability [Verify current status] |

```ada
pragma Profile (Ravenscar);
pragma Partition_Elaboration_Policy (Sequential);
```

Ravenscar is designed so that response-time analysis (rate-monotonic or deadline-monotonic) can be applied, and priority ceiling protocol on protected objects avoids unbounded priority inversion. SPARK supports Ravenscar tasking and can check data-flow properties across tasks (for example, that shared variables are only accessed through protected objects).

```mermaid
flowchart TD
    A[Periodic sensor task, high priority] -->|Set| P[Protected object: latest reading]
    P -->|Get| B[Control task, medium priority]
    B -->|Set| Q[Protected object: actuator command]
    Q -->|Get| C[Actuator task, high priority]
    D[Diagnostics task, low priority] -->|Get| P
    D -->|Get| Q
    E[Priority ceiling protocol on P and Q prevents unbounded priority inversion]
```

### Contract-Based Programming (Ada 2012 and Later)

Contracts make specifications executable and checkable.

```ada
function Safe_Speed
  (Distance_Mm : Natural;
   Requested   : Integer) return Integer
with
  Pre  => Distance_Mm <= 100_000,
  Post => Safe_Speed'Result in -1_500 .. 1_500
          and (if Distance_Mm <= 300 then Safe_Speed'Result = 0);
```

- **`Pre`**: what the caller must guarantee.
- **`Post`**: what the function guarantees on return (`'Result` names the return value, `'Old` names a value on entry).
- **`Type_Invariant`**: a property that must hold for all values of a private type outside its package.
- **Predicates**: `Static_Predicate` and `Dynamic_Predicate` restrict subtype values beyond a simple range.

```ada
subtype Even_Percent is Integer range 0 .. 100
  with Dynamic_Predicate => Even_Percent mod 2 = 0;
```

Contracts can be checked at runtime (`pragma Assertion_Policy (Check)` or `-gnata`) in test builds and proved statically with SPARK.

### SPARK

#### What SPARK Is

SPARK restricts Ada to a subset where:

- Every construct has unambiguous, well-defined semantics.
- Data flow (what reads and writes what) is explicit and checkable.
- Aliasing that would confuse reasoning is prevented; SPARK uses an ownership model for access types (pointers) inspired by the same ideas as Rust's borrowing [restrictions apply].
- Verification conditions can be generated and discharged by automatic provers.

A package or subprogram is placed in the SPARK subset with the `SPARK_Mode` aspect:

```ada
package Limiter with SPARK_Mode => On is
   --  everything here is analyzed by GNATprove
end Limiter;
```

Code outside SPARK (for example a hardware driver using features beyond the subset) is marked `SPARK_Mode => Off`, and the boundary is specified with contracts so the proved code can rely on stated assumptions.

#### Levels of Assurance

| Level | Goal | What GNATprove establishes |
| --- | --- | --- |
| **Stone** | Valid SPARK | Code conforms to the SPARK subset |
| **Bronze** | Initialization and data flow | No use of uninitialized variables, correct data dependencies |
| **Silver** | Absence of Run-Time Errors (AoRTE) | No overflow, range violation, index out of bounds, division by zero, and so on |
| **Gold** | Key integrity properties | Functional properties expressed as contracts hold (for example "output never exceeds the limit") |
| **Platinum** | Full functional correctness | Complete specification of behavior is proved (rare, high effort) |

Most industrial projects target Silver as the baseline for critical code and Gold for the most safety-relevant functions. Levels are an adoption guide from the SPARK user documentation, not a certification scheme.

#### Data and Information Flow Contracts

```ada
package Filter with SPARK_Mode => On
  with Abstract_State => State, Initializes => State
is
   procedure Update (Sample : Integer)
     with Global => (In_Out => State),
          Depends => (State =>+ Sample);

   function Output return Integer
     with Global => (Input => State);
end Filter;
```

- **`Global`** states which global variables a subprogram reads or writes.
- **`Depends`** states which outputs depend on which inputs; GNATprove checks that the implementation matches (`=>+` means "depends on itself and on Sample").
- **`Abstract_State`** hides package-level variables behind a name, so clients reason about state without seeing its representation.

These annotations make accidental coupling and hidden state visible and checkable, which is valuable for freedom-from-interference arguments.

#### Worked Example: Proved Speed Limiter

The example mirrors a typical safety monitor: given a sensor state and a requested velocity, produce a bounded output and fail closed on invalid data.

```ada
--  limiter.ads
package Limiter with SPARK_Mode => On is

   Max_Velocity  : constant := 1_500;   --  mm/s
   Slow_Velocity : constant := 300;
   Stop_Distance : constant := 300;     --  mm
   Slow_Distance : constant := 1_000;

   subtype Velocity is Integer range -2_000 .. 2_000;
   subtype Distance is Natural range 0 .. 100_000;

   type Sensor_Status is (Valid, Stale, Fault);

   function Limit
     (Status    : Sensor_Status;
      Dist      : Distance;
      Requested : Velocity) return Velocity
   with
     Post =>
       --  never exceeds the absolute maximum
       Limit'Result in -Max_Velocity .. Max_Velocity
       --  invalid data or close obstacle means stop
       and (if Status /= Valid or else Dist <= Stop_Distance
            then Limit'Result = 0)
       --  slow zone bounds the magnitude
       and (if Status = Valid
               and then Dist > Stop_Distance
               and then Dist <= Slow_Distance
            then Limit'Result in -Slow_Velocity .. Slow_Velocity)
       --  the limiter never increases the magnitude of the request
       and abs Limit'Result <= abs Requested;

end Limiter;
```

```ada
--  limiter.adb
package body Limiter with SPARK_Mode => On is

   function Clamp (V : Velocity; Ceiling : Natural) return Velocity
   with
     Pre  => Ceiling <= Max_Velocity,
     Post => Clamp'Result in -Ceiling .. Ceiling
             and abs Clamp'Result <= abs V
   is
   begin
      if V > Ceiling then
         return Ceiling;
      elsif V < -Ceiling then
         return -Ceiling;
      else
         return V;
      end if;
   end Clamp;

   function Limit
     (Status    : Sensor_Status;
      Dist      : Distance;
      Requested : Velocity) return Velocity
   is
   begin
      if Status /= Valid or else Dist <= Stop_Distance then
         return 0;
      elsif Dist <= Slow_Distance then
         return Clamp (Requested, Slow_Velocity);
      else
         return Clamp (Requested, Max_Velocity);
      end if;
   end Limit;

end Limiter;
```

Running the prover (see the toolchain section) attempts to discharge every runtime check and every postcondition. Note what this establishes: for all inputs satisfying the types, the output obeys the stated contract. It does not establish that the thresholds themselves are the right ones for the hazard; that comes from the safety requirements and hazard analysis.

#### Loop Invariants

Provers cannot infer what a loop accomplishes on their own; loop invariants supply the missing summary.

```ada
type Sample_Array is array (Positive range <>) of Natural;

function Max_Of (A : Sample_Array) return Natural
with
  Pre  => A'Length > 0,
  Post => (for all I in A'Range => Max_Of'Result >= A (I))
          and (for some I in A'Range => Max_Of'Result = A (I))
is
   Result : Natural := A (A'First);
begin
   for I in A'Range loop
      pragma Loop_Invariant
        (for all K in A'First .. I - 1 => Result >= A (K));
      pragma Loop_Invariant
        (for some K in A'Range => Result = A (K));
      if A (I) > Result then
         Result := A (I);
      end if;
   end loop;
   return Result;
end Max_Of;
```

Loop invariants and, where needed, `Loop_Variant` (for termination), `Ghost` code, and lemmas are the main manual effort in SPARK proof work. Well-chosen subtypes and small functions reduce the amount of hand-written proof.

#### Ghost Code

Ghost entities exist only for specification and proof and are erased from the executable:

```ada
Total_Ticks : Natural := 0 with Ghost;

procedure Record_Tick with Post => Total_Ticks = Total_Ticks'Old + 1;
```

Ghost code lets contracts refer to history or models (for example a mathematical model of a queue) without adding runtime cost.

#### Pointers and Ownership

SPARK supports access types under an ownership policy: at any time a designated object has a single owner, and borrowing and observing follow rules similar in spirit to Rust's. This enables proved linked structures without garbage collection, with restrictions on aliasing and on certain dynamic memory patterns. High-integrity projects often avoid dynamic allocation entirely, using bounded containers (for example the SPARK formal containers or the Ada.Containers.Bounded_* family) instead.

### Toolchain: GNAT and GNATprove

| Tool | Role |
| --- | --- |
| **GNAT** (GCC-based Ada compiler, GNAT Pro, GNAT Community historically, and FSF GNAT) | Compiles Ada; supports embedded and Ravenscar runtimes |
| **GNATprove** | SPARK static verifier; generates verification conditions, drives provers (Why3 with Alt-Ergo, CVC5, Z3) |
| **GNATcheck** | Coding standard and restriction checking |
| **GNATtest** | Unit-test scaffolding generation |
| **GNATcoverage** | Structural coverage analysis (statement, decision, MC/DC) at the object or source level |
| **GNATstack, GNATmetric, GNATcompare** | Stack usage, metrics, and comparison of builds |
| **GNAT Studio** | IDE with SPARK integration |
| **Alire (`alr`)** | Package manager and build tool for Ada and SPARK crates |
| **AUnit, GNATfuzz** | Unit test framework; fuzzing support [Verify current status of each] |

Distribution and licensing models (commercial, community, and FSF builds) have changed over the years; check current terms before selecting a toolchain for a project [Verify current status].

#### Project Setup with Alire

```bash
# Install Alire from its distribution, then:
alr init --bin safety_monitor
cd safety_monitor
alr with gnatprove              # add the prover toolchain as a dependency
alr build
alr exec -- gnatprove -P safety_monitor.gpr --level=2 --report=all
```

```ada
--  safety_monitor.gpr (excerpt)
project Safety_Monitor is
   for Source_Dirs use ("src");
   for Object_Dir  use "obj";
   for Main        use ("main.adb");

   package Compiler is
      for Default_Switches ("Ada") use
        ("-gnat2022", "-gnatwa", "-gnaty", "-gnata", "-O2", "-g");
   end Compiler;

   package Prove is
      for Proof_Switches ("Ada") use ("--level=2", "--prover=cvc5,z3,altergo");
   end Prove;
end Safety_Monitor;
```

Switch names and defaults vary by GNAT version; check the documentation of the release in use. `-gnata` enables assertions and contracts at runtime for testing builds.

#### Reading GNATprove Output

```bash
gnatprove -P safety_monitor.gpr --level=2 --report=all
```

```plaintext
limiter.adb:31:22: info: range check proved
limiter.ads:24:10: info: postcondition proved
limiter.adb:18:07: medium: overflow check might fail
```

- **`info: ... proved`** means the check was discharged.
- **`medium` or `high` messages** mean the prover could not discharge the check; the cause may be a real defect, a missing contract, or an insufficient proof level or timeout. Investigate by adding preconditions, tightening subtypes, adding loop invariants, or increasing `--level` and timeouts.
- Use `--level=0` to `--level=4` (or `--timeout`, `--steps`) to balance proof effort against time. Higher levels try harder and cost more time.
- Proof runs should be recorded per commit in CI so regressions in proof status are visible.

### Verification Workflow

```mermaid
flowchart LR
    A[Requirements] --> B[Specification as contracts]
    B --> C[Implementation in SPARK subset]
    C --> D[GNATprove: flow analysis]
    D --> E[GNATprove: proof of AoRTE and contracts]
    E --> F{All checks proved?}
    F -->|no| G[Refine contracts, invariants, or code]
    G --> C
    F -->|yes| H[Test remaining non-SPARK code and integration]
    H --> I[Structural coverage with GNATcoverage]
    I --> J[Evidence for safety case]
```

**Combining proof and test.** SPARK's assurance is strongest when the assumptions of the proof are themselves checked:

- Non-SPARK code (drivers, FFI, hardware access) is tested, and its contracts are enforced with runtime assertions in test builds.
- The same contracts serve as executable oracles for unit tests (compile with `-gnata`).
- Where the standard (for example DO-178C with the DO-333 formal methods supplement) accepts proof in place of some testing, that substitution must be justified in the certification plan and agreed with the assessor [applicability depends on standard, level, and authority].

### Certification and Standards Context

| Standard | Relevance of Ada and SPARK |
| --- | --- |
| DO-178C and DO-333 | Long history in airborne software; DO-333 recognizes formal methods as verification evidence; tool qualification per DO-330 |
| EN 50128 | Railway; Ada and SPARK are recommended or highly recommended languages at high SILs in the language tables [check the current edition] |
| IEC 61508 | Language guidance favors strongly typed, restricted languages; Ada subsets fit well |
| ISO 26262 | Automotive; strongly typed languages with restricted subsets and static analysis are favored [check the current edition] |
| IEC 62304 | Medical device software lifecycle |
| ECSS and NASA standards | Space; Ada widely used historically |
| Common Criteria and security assurance | SPARK used in high-assurance security components |

As with any language, compliance depends on the whole process: requirements, design, coding standard, verification, configuration management, and tool qualification. Qualified variants of GNAT and GNATprove-related tools (with qualification kits) have been offered by AdaCore for certain standards and levels [Verify current status]. Confirm scope, versions, and assessor acceptance for your project.

### Coding Standards and Restrictions for High Integrity

Ada offers standard **pragmas and restrictions** to constrain the language for analyzability.

```ada
pragma Restrictions (No_Allocators);            --  no dynamic allocation
pragma Restrictions (No_Recursion);             --  bounded stack use
pragma Restrictions (No_Floating_Point);        --  where fixed-point suffices
pragma Restrictions (No_Exception_Propagation);
pragma Restrictions (No_Implicit_Heap_Allocations);
pragma Restrictions (No_Dispatching_Calls);     --  no dynamic dispatch, where required
pragma Restrictions (No_Finalization);
pragma Restrictions (Max_Tasks => 4);
pragma Profile (Ravenscar);
pragma Normalize_Scalars;                       --  make uninitialized scalars detectable
pragma Initialize_Scalars;                      --  GNAT: set uninitialized scalars to invalid values
pragma Suppress_Initialization;                 --  only when justified
```

Established rule sets include:

- **Guide for the Use of the Ada Programming Language in High Integrity Systems** (ISO/IEC TR 15942), which describes language feature selection for high integrity.
- **AdaCore's and industry coding standards** enforced with GNATcheck.
- **MISRA-style** or **JSF-style** guidelines adapted to Ada by organizations that use them [project-specific].
- **The SPARK subset itself** acts as a strict coding standard when `SPARK_Mode` is on.

### Interfacing with C, C++, and Other Languages

```ada
with Interfaces.C; use Interfaces.C;

package Vendor_Bus is

   function Spi_Transfer
     (Tx  : access unsigned_char;
      Rx  : access unsigned_char;
      Len : size_t) return int
   with Import, Convention => C, External_Name => "vendor_spi_transfer";

end Vendor_Bus;
```

- `Import`, `Export`, and `Convention => C` bind to C libraries; `Convention => C_Pass_By_Copy`, `Interfaces.C.Strings`, and `Interfaces.C.Pointers` cover common cases.
- Wrap imported functions in a thin Ada package that validates arguments, converts error codes to a proper type, and states the assumptions in contracts. Mark the wrapper `SPARK_Mode => Off` for the body if it uses unsupported features, and give the specification a SPARK-visible contract with `Global => null` and appropriate preconditions.
- For hardware registers, use **representation clauses** and **address clauses** to map records onto memory-mapped registers:

```ada
type Control_Register is record
   Enable   : Boolean;
   Mode     : Natural range 0 .. 3;
   Reserved : Natural range 0 .. 2**5 - 1;
end record
with Size => 8;

for Control_Register use record
   Enable   at 0 range 0 .. 0;
   Mode     at 0 range 1 .. 2;
   Reserved at 0 range 3 .. 7;
end record;

Ctrl : Control_Register
  with Volatile, Address => System'To_Address (16#4002_0000#);
```

Representation clauses give bit-exact control without manual masking and shifting, and the compiler checks that the layout is consistent with the declared sizes.

### Embedded and Real-Time Deployment

- **Runtimes**: GNAT provides bare-metal ("zero footprint", "light", "light-tasking", and "embedded") runtimes for Arm Cortex-M and Cortex-R, RISC-V, and other targets. Ravenscar-based runtimes map tasks to the hardware without an operating system [Verify supported targets for your release].
- **Ada Drivers Library**: community drivers for common microcontrollers and boards [maintenance varies].
- **Stack and memory**: use GNATstack for static stack bound analysis (relies on no recursion and bounded call graphs), and prefer static allocation with `No_Allocators`.
- **Determinism**: avoid dynamic dispatch and heap use where analysis requires it; use protected objects with priority ceilings; measure worst-case execution time with hardware traces or dedicated WCET tools, because SPARK proves functional properties but not timing.
- **Real-time Linux and RTOSes**: Ada tasking can map onto OS threads (for example on Linux with PREEMPT_RT, or on VxWorks, QNX, and other certified RTOSes that provide Ada runtimes or POSIX interfaces) [Verify availability per platform].

### Ada and SPARK in Robotics and Automation

| Use case | How Ada/SPARK helps |
| --- | --- |
| Safety monitor between planner and drives | Proved limiter logic, fail-closed behavior, Ravenscar tasking with analyzable timing |
| Protective stop and interlock logic | State machines with exhaustive case coverage and proved invariants |
| Safe communication layer (sequence numbers, CRC, timeouts) | Modular types for counters, proved parsing without buffer overruns |
| Motor control firmware | Fixed-point arithmetic, range-checked types for currents and speeds, representation clauses for registers |
| Fieldbus and protocol stacks | Bit-level record layouts, strong typing of message fields |
| Robot-to-cloud or ROS 2 interface | Bindings exist in the community (for example ROS 2 Ada bindings) [maturity varies]; commonly a safe boundary via a C interface or bridge |
| Autonomous vehicles and drones | Ada and SPARK have flight-software heritage; used for safety kernels, separation monitors, and avionics-like components |

#### Example: State Machine with Exhaustive Handling

```ada
type Robot_Mode is (Off, Idle, Running, Protective_Stop, Fault);
type Event is (Power_On, Start, Stop, Obstacle, Sensor_Lost, Reset);

function Next (M : Robot_Mode; E : Event) return Robot_Mode is
  (case M is
     when Off =>
       (if E = Power_On then Idle else Off),
     when Idle =>
       (case E is
          when Start       => Running,
          when Sensor_Lost => Fault,
          when others      => Idle),
     when Running =>
       (case E is
          when Stop        => Idle,
          when Obstacle    => Protective_Stop,
          when Sensor_Lost => Fault,
          when others      => Running),
     when Protective_Stop =>
       (case E is
          when Reset       => Idle,
          when Sensor_Lost => Fault,
          when others      => Protective_Stop),
     when Fault =>
       (if E = Reset then Idle else Fault))
with Post =>
  --  no transition from Fault or Protective_Stop directly to Running
  (if M in Fault | Protective_Stop then Next'Result /= Running);
```

An expression function with a `case` expression must cover all enumeration values (the compiler enforces completeness, so adding a new mode forces every handler to be updated), and the postcondition states a safety property that GNATprove checks over every case.

### Comparison with Rust, C, and C++

| Aspect | Ada / SPARK | Rust | C / C++ (with MISRA or similar) |
| --- | --- | --- | --- |
| Language standard | ISO standard, stable revisions | Reference plus specification work in progress [Verify current status] | ISO standards with subset rules layered on |
| Memory safety | Strong typing, bounds checks, no unchecked conversions unless requested; SPARK proves absence of runtime errors | Ownership and borrowing in safe code | Programmer responsibility plus static analysis |
| Formal proof | Integrated (GNATprove, deductive) | External tools (Kani, Creusot, Prusti, Verus) with varying maturity | External tools (Frama-C, others) |
| Concurrency | Built-in tasking, protected objects, Ravenscar for analyzability | Threads, async, ownership-enforced data-race freedom | Libraries and RTOS APIs |
| Range-constrained types | Native and pervasive | Newtypes and validation by convention | Manual |
| Ecosystem size | Small, focused, high-integrity heritage | Large and growing | Very large |
| Robotics library ecosystem | Limited | Growing (ROS 2 clients, nalgebra, and so on) | Dominant (ROS 2, MoveIt, Nav2) |
| Qualified toolchains | Long-established commercial offerings | Emerging (for example Ferrocene) [Verify current status] | Widely available |
| Learning curve | Verbose syntax, contract and proof skills for SPARK | Borrow checker, lifetimes | Familiar but error-prone |
| Hiring pool | Small | Growing | Large |

The two languages are not competitors in every setting: Ada and SPARK can also be combined with Rust or C++ in one system, with the safety kernel in SPARK and higher-level orchestration elsewhere.

### Testing Ada and SPARK Code

Even proved code benefits from tests, because proofs depend on specifications and assumptions that tests can challenge.

```ada
with AUnit.Assertions; use AUnit.Assertions;
with AUnit.Test_Cases;
with Limiter;          use Limiter;

package body Limiter_Tests is

   procedure Test_Stale_Stops (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
   begin
      Assert (Limit (Stale, 5_000, 1_000) = 0, "stale sensor must stop");
   end Test_Stale_Stops;

   procedure Test_Slow_Zone (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
   begin
      Assert (Limit (Valid, 800, 1_500) = Slow_Velocity, "slow zone clamp");
   end Test_Slow_Zone;

   procedure Test_Negative_Extreme (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
   begin
      Assert (Limit (Valid, 5_000, -2_000) = -Max_Velocity, "negative clamp");
   end Test_Negative_Extreme;

end Limiter_Tests;
```

Testing practices:

- Build test executables with contracts enabled (`-gnata`) so contract violations in non-proved code are caught.
- Target requirements-based tests, boundary values, and fault injection (stale, invalid, out-of-range data).
- Measure structural coverage with GNATcoverage to the level the standard requires (statement, decision, or MC/DC), and combine with proof evidence as your plan allows.
- Use fuzzing on parsers that sit at trust boundaries, particularly in non-SPARK code.
- Run hardware-in-the-loop tests for timing and integration behavior, since proof does not cover hardware faults, clocks, or electrical behavior.

### Adoption Strategy

1. **Choose the scope of proof.** Start with the smallest safety-relevant kernels (limiters, monitors, protocol parsers), not the entire system.
2. **Adopt SPARK incrementally.** Use `SPARK_Mode` per package, achieve Stone and Bronze first, then Silver (AoRTE), then Gold for critical properties.
3. **Design for provability.** Use tight subtypes, small pure functions, explicit data flow, bounded containers, and avoid features that complicate reasoning.
4. **Keep proofs in CI.** Fail the build on new unproved checks; archive proof reports as evidence.
5. **Document assumptions.** Every `SPARK_Mode => Off` boundary, every imported function, and every hardware assumption becomes a recorded assumption in the safety case.
6. **Plan tool qualification.** Decide with the assessor whether GNATprove results are used to replace testing (which may require tool qualification) or only as supplementary evidence.
7. **Train the team.** Proof skills (contracts, loop invariants, ghost code) take time to build; budget for it.
8. **Integrate with the wider system.** Define validated interfaces from ROS 2, perception, and planning software into the safety kernel, and keep an independent hardware safety layer.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Treating a proved property as a proved safety requirement | Wrong or incomplete specification goes unnoticed | Derive contracts from hazard analysis; review them independently |
| Suppressing runtime checks for speed without proof | Silent errors in the field | Keep checks on, or prove AoRTE first and justify suppression |
| Unproved checks left as warnings | Latent runtime errors | Enforce a zero-unproved policy in CI, or record justified assumptions |
| Overly weak contracts | Proof succeeds but says little | Review postconditions for strength; aim for Gold-level properties on key functions |
| Overly strong preconditions | Callers cannot satisfy them, or they push the burden to unproved code | Check that call sites are also proved; validate inputs at trust boundaries |
| Using `SPARK_Mode => Off` broadly | Proof coverage evaporates | Confine it to thin, tested wrappers with explicit contracts |
| Ignoring timing | A correct function misses its deadline | Ravenscar analysis, WCET measurement, and on-target timing tests |
| Floating-point surprises | Proof of AoRTE for floats requires care; rounding effects | Prefer fixed-point or integers in safety paths; use SPARK's float support carefully [Verify current prover capabilities] |
| Prover timeouts mistaken for defects | Wasted effort | Split functions, add intermediate assertions, adjust level and timeouts |
| Using different compiler flags in test and release | Evidence does not match the shipped binary | Pin flags in the project file and build the same configuration for verification |
| Dynamic allocation or unbounded recursion in safety code | Non-deterministic memory and stack use | `No_Allocators`, `No_Recursion`, static analysis with GNATstack |
| Assuming language safety replaces process | Certification gaps | Follow the standard's lifecycle, traceability, and verification requirements |
| Unpinned toolchain and prover versions | Proof results change between machines | Pin versions, record prover configuration in the repository |

### Best Practices

**Key Points**

- **Specify first.** Write contracts that capture requirements before or alongside the implementation, and review them as safety artifacts.
- **Use the type system as a specification tool.** Subtypes with ranges, distinct numeric types, enumerations, and predicates eliminate whole classes of errors before proof begins.
- **Prove absence of runtime errors everywhere in safety code**, then prove functional properties for the highest-risk functions.
- **Fail closed.** Treat invalid, stale, or out-of-range data as a fault that drives the system to a safe state; prove that this behavior holds.
- **Prefer static resources.** Fixed-size buffers, bounded containers, and statically allocated tasks keep memory and timing analyzable.
- **Use Ravenscar or Jorvik** for concurrency in safety-related tasks, with priority ceilings on protected objects.
- **Isolate non-SPARK code** behind small, well-specified, well-tested interfaces.
- **Automate everything**: compile with strict warnings, run GNATprove, GNATcheck, tests, and coverage in CI, and archive the outputs.
- **Pin and archive** the compiler, prover, runtime, project files, and prover configuration.
- **Keep an independent hardware safety layer**: watchdogs, safe torque off, and emergency stop remain necessary regardless of software assurance.
- **Involve the assessor early** so that the role of proof, test, and tool qualification in the safety case is agreed upfront.

### Conclusion

Ada supplies a language foundation built for reliability: strong and range-constrained types, explicit interfaces, runtime checks, built-in real-time concurrency, and low-level control for embedded targets. SPARK adds a formally analyzable subset and a prover that can show, for all inputs, that a program is free of runtime errors and satisfies its contracts, turning specifications into checked artifacts. In robotics and automation these strengths suit safety monitors, protective stop logic, communication layers, and motor control firmware, especially when combined with an architecture that separates safety-related from general-purpose software and keeps an independent hardware backstop. The approach demands specification discipline, proof skills, and attention to timing, assumptions, and tool qualification, and it does not replace hazard analysis or process compliance. Language revisions, toolchain editions, standards coverage, and qualification kits evolve, so verify current capabilities and certificates against vendor documentation and confirm them with your assessor before citing them in a safety case.

**Related Topics**

- SPARK proof techniques: loop invariants, ghost code, lemmas, and interactive proof with Why3 and Coq
- Ravenscar and Jorvik response-time analysis and priority ceiling protocol
- DO-178C, DO-333, and DO-330 for airborne software and formal methods credit
- EN 50128 and IEC 61508 language and tool qualification requirements
- GNATcoverage and MC/DC measurement for Ada
- Ada Drivers Library and bare-metal Ada on Arm Cortex-M and RISC-V
- Interfacing SPARK safety kernels with ROS 2 and C++ perception stacks
- Frama-C and ACSL as a formal verification approach for C code
- Rust verification tools (Kani, Creusot, Verus) compared with SPARK
- Design by contract and runtime assertion checking in other languages