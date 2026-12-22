## Motor Start Stop with Overload Alarm

### Overview

A motor start/stop circuit with an overload alarm is one of the most common PLC capstone projects. It combines seal-in (latching) logic, fail-safe stop and emergency-stop wiring, thermal overload protection, alarm annunciation with acknowledge/reset handling, and run-time supervision. This reference builds a **single three-phase motor starter (direct-on-line, DOL) controlled by a PLC**, with start and stop pushbuttons, an overload relay contact, a contactor feedback input, and an alarm horn plus pilot lamps.

**Learning objectives**

- Explain why stop and overload inputs are wired normally closed (NC) and how that produces fail-safe behavior.
- Implement seal-in start/stop logic with stop-dominant priority in ladder logic and IEC 61131-3 Structured Text (ST).
- Detect and latch an overload trip, and implement a horn with silence/acknowledge and a flashing alarm lamp.
- Add contactor feedback supervision (failure to start, failure to stop / welded contactor).
- Add an anti-restart rule so the motor does not restart automatically after a trip is reset or after power returns.
- Verify the design with a structured test plan.

> **Safety disclaimer:** This project is educational. The PLC program is not a substitute for hardwired protective devices. The emergency stop must interrupt the contactor coil circuit through hardwired contacts (or a certified safety relay or safety PLC) independent of the standard PLC program, and the overload relay protects the motor and wiring independently of the PLC. Applicable codes and standards (for example IEC 60204-1, NFPA 79, IEC 60947-4-1, and local electrical codes) vary by jurisdiction and application. Always have a qualified person verify wiring, ratings, and lockout/tagout procedures before energizing real equipment. Behavior may vary by PLC vendor, runtime, and scan configuration.

---

### Requirements Specification

| ID | Requirement |
| --- | --- |
| R1 | A momentary Start pushbutton starts the motor via a contactor `KM1`. |
| R2 | A momentary Stop pushbutton stops the motor. Stop has priority over Start. |
| R3 | The Stop pushbutton and the emergency-stop circuit are wired normally closed; a broken wire stops the motor. |
| R4 | A thermal overload relay `F1` has an NC auxiliary contact wired to a PLC input. When it opens, the motor stops immediately. |
| R5 | An overload trip latches an alarm. The alarm remains latched until the cause is cleared and an operator presses Reset. |
| R6 | The alarm drives a horn and a flashing red lamp. An Acknowledge/Silence button silences the horn but keeps the lamp (steady) while the alarm condition persists. |
| R7 | After an overload reset, the motor must not restart on its own. A new Start command is required. |
| R8 | After a PLC power loss and restoration, the motor must not restart on its own. |
| R9 | If the contactor feedback does not confirm running within 2 s of the run command, a "failed to start" alarm is raised and the run command is removed. |
| R10 | If the feedback still shows running 2 s after the run command is removed, a "contactor stuck" alarm is raised. |
| R11 | A green lamp shows running, a white lamp shows ready, and a red lamp shows alarm. |
| R12 | A Lamp Test pushbutton lights all lamps and the horn is not sounded during the test. |
| R13 | Run hours and number of starts are counted for maintenance. |
| R14 | A minimum off time between starts (anti-short-cycle) of 10 s is enforced. |

---

### System Architecture

**Power circuit (three-phase DOL starter)**

```plaintext
L1 L2 L3
|  |  |
[Q1  Motor circuit breaker or fuses]
|  |  |
[KM1 Main contactor, power contacts]
|  |  |
[F1  Thermal overload relay]
|  |  |
 U  V  W  --> Motor M1
```

**Control circuit concept**

- The PLC output `qKM1` energizes the contactor coil through an interposing relay or directly (if the output module is rated for the coil inrush and holding current).
- A **hardwired emergency-stop chain** (E-stop contacts and, where required, a safety relay) is placed in series with the coil supply so that pressing the E-stop de-energizes `KM1` regardless of the PLC state.
- The **overload NC contact** (`F1`, terminals 95-96) is wired to a PLC input. Many designs also place it in series with the coil, as a hardwired second layer of protection.
- An **auxiliary NO contact on `KM1`** is wired back to a PLC input as run feedback.

```mermaid
flowchart LR
    SB1[Stop PB NC] --> PLC
    SB2[Start PB NO] --> PLC
    F1[Overload F1 NC 95-96] --> PLC
    ES[E-stop status NC] --> PLC
    KMaux[KM1 aux NO feedback] --> PLC
    SB3[Ack Silence PB NO] --> PLC
    SB4[Reset PB NO] --> PLC
    SB5[Lamp Test PB NO] --> PLC
    PLC[PLC CPU and I/O] --> RLY[Interposing relay or direct coil]
    RLY --> ESC[Hardwired E-stop chain]
    ESC --> KM1[KM1 contactor coil]
    PLC --> H1[Green run lamp]
    PLC --> H2[Red alarm lamp]
    PLC --> H3[White ready lamp]
    PLC --> HN[Horn]
```

---

### Input and Output Assignment

#### Digital inputs

| Address | Symbol | Description | Contact type | Healthy state |
| --- | --- | --- | --- | --- |
| %IX0.0 | `ixStop` | Stop pushbutton | NC | TRUE (closed) |
| %IX0.1 | `ixStart` | Start pushbutton | NO | FALSE |
| %IX0.2 | `ixOvl_OK` | Overload relay F1 auxiliary contact (95-96) | NC | TRUE (closed) |
| %IX0.3 | `ixEStop_OK` | Emergency-stop circuit status | NC | TRUE (closed) |
| %IX0.4 | `ixKM1_Fb` | KM1 auxiliary contact (run feedback) | NO | TRUE when contactor closed |
| %IX0.5 | `ixAck` | Acknowledge / horn silence | NO | FALSE |
| %IX0.6 | `ixReset` | Alarm reset | NO | FALSE |
| %IX0.7 | `ixLampTest` | Lamp test | NO | FALSE |

#### Digital outputs

| Address | Symbol | Description |
| --- | --- | --- |
| %QX0.0 | `qKM1` | Contactor coil (via interposing relay) |
| %QX0.1 | `qLampRun` | Green: motor running |
| %QX0.2 | `qLampReady` | White: ready to start |
| %QX0.3 | `qLampAlarm` | Red: alarm |
| %QX0.4 | `qHorn` | Alarm horn |

**Key Points**

- **Why NC for Stop, E-stop, and overload:** an NC contact reads TRUE when healthy. A broken wire, loose terminal, or tripped device reads FALSE, which the program treats as a stop. If these were wired NO, a broken wire would silently disable the protection.
- **Why Start is NO:** a broken Start wire simply prevents starting, which is a safe failure.
- Use a **feedback contact** rather than assuming the contactor closed. The PLC output only commands the coil; the auxiliary contact proves what actually happened.
- Check the output module's rating against the coil's inrush and sealed current, and add surge suppression across inductive loads [Inference: required rating and suppression depend on the specific contactor and output module].

---

### Core Concept: Seal-In (Latching) Logic

A **seal-in circuit** (also called a holding circuit) lets a momentary Start pushbutton keep the motor running. The output's own contact is placed in parallel with the Start contact, so once the output turns ON it keeps itself ON after Start is released. A series Stop contact breaks the circuit.

$$\text{Run} = (\text{Start} \lor \text{Run}) \land \text{Stop\_OK} \land \text{Ovl\_OK} \land \text{EStop\_OK}$$

Because every permissive term is in series with the whole expression, **Stop is dominant**: if Stop is pressed while Start is also held, the result is FALSE.

#### Basic ladder rung

```text
|--+--[ ixStart ]--+--[ ixStop ]--[ ixOvl_OK ]--[ ixEStop_OK ]--( qRunCmd )--|
|                |
   +--[ qRunCmd ]---+
```

**Key Points**

- The Stop, overload, and E-stop contacts are placed **after** the parallel branch, so they interrupt both the Start path and the seal-in path.
- A set/reset (latch/unlatch) implementation is also possible, but the seal-in rung is more transparent and naturally drops out on power loss, which supports requirement R8. Retentive (latched) bits would need explicit handling to avoid an unexpected restart after power-up.
- The rung is evaluated every scan, so the response to Stop is limited by the scan time plus the input filter time, not by the motor.

---

### State Machine Design

For a more rigorous implementation, model the starter as a **finite state machine (FSM)**: a model in which the controller occupies exactly one state at a time and defined events (button presses, timer expiry, faults) trigger transitions.

```mermaid
stateDiagram-v2
    [*] --> ST_STOPPED
    ST_STOPPED --> ST_STARTING: Start pressed and permissives OK and anti-short-cycle elapsed
    ST_STARTING --> ST_RUNNING: Feedback confirmed within 2 s
    ST_STARTING --> ST_FAULT: Feedback timeout or stop or overload
    ST_RUNNING --> ST_STOPPED: Stop pressed
    ST_RUNNING --> ST_FAULT: Overload or E-stop or feedback lost
    ST_FAULT --> ST_STOPPED: Cause cleared and Reset pressed
```

#### State output table

| State | `qKM1` | Green | White | Red | Horn | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `ST_STOPPED` | OFF | OFF | ON (if ready) | OFF | OFF | Waiting for a Start command |
| `ST_STARTING` | ON | OFF | OFF | OFF | OFF | Waiting up to 2 s for feedback |
| `ST_RUNNING` | ON | ON | OFF | OFF | OFF | Normal operation |
| `ST_FAULT` | OFF | OFF | OFF | Flashing or steady | Per alarm logic | Latched until reset |

---

### Alarm Logic

An alarm system should distinguish between the **condition** (is the problem present now?) and the **latched alarm** (has a problem occurred that the operator has not yet cleared?).

| Alarm | Trigger condition | Latched | Cleared by |
| --- | --- | --- | --- |
| Overload trip | `ixOvl_OK = FALSE` while not already faulted | Yes | Overload contact closed again, then Reset |
| E-stop | `ixEStop_OK = FALSE` | Yes | E-stop released, then Reset |
| Failed to start | No feedback 2 s after `qKM1` on | Yes | Reset |
| Contactor stuck | Feedback still ON 2 s after `qKM1` off | Yes | Feedback gone, then Reset |

#### Horn and lamp behavior (acknowledge handling)

| Condition | Horn | Red lamp |
| --- | --- | --- |
| New alarm, not acknowledged | ON | Flashing |
| Alarm acknowledged, condition still present | OFF | Steady ON |
| Condition cleared, alarm not yet reset | OFF | Steady ON (or slow flash to prompt reset) |
| Reset accepted, no condition | OFF | OFF |

**Key Points**

- **Acknowledge** silences the horn and changes flashing to steady. It must not clear the alarm.
- **Reset** only works after the physical condition is gone. Allowing reset while the overload contact is still open would simply re-latch the fault on the next scan, and in a poorly designed system could allow a restart into a hazardous condition.
- A thermal overload relay typically needs a cool-down period before its contact can be reset (manually or automatically, depending on the device). The alarm logic should wait for the contact to close rather than assume a fixed time [Inference: cool-down time depends on the relay model, trip class, and motor load].

---

### Structured Text Implementation

The code uses IEC 61131-3 ST. Syntax details (enumeration scoping, timer instance declaration, `AT` addressing) differ slightly between CODESYS, TIA Portal, Studio 5000, and OpenPLC [Inference: adjust per target runtime].

#### State enumeration

```pascal
TYPE E_Motor_State :
(
    ST_STOPPED := 0,
    ST_STARTING,
    ST_RUNNING,
    ST_FAULT
);
END_TYPE
```

#### Main program

The scan order is deliberate: read inputs, evaluate faults, run the state machine, then drive outputs from the resulting state. Outputs are assigned in a single place so that no conflicting writes occur.

```pascal
PROGRAM PRG_MotorStartStop
VAR CONSTANT
    T_FB_START    : TIME := T#2s;    (* feedback must appear within this time *)
    T_FB_STOP     : TIME := T#2s;    (* feedback must drop within this time *)
    T_MIN_OFF     : TIME := T#10s;   (* anti-short-cycle *)
    T_STATE_FLASH : TIME := T#500ms;
END_VAR

VAR
    (* Physical I/O *)
    ixStop       AT %IX0.0 : BOOL;   (* NC: TRUE = not pressed *)
    ixStart      AT %IX0.1 : BOOL;   (* NO *)
    ixOvl_OK     AT %IX0.2 : BOOL;   (* NC: TRUE = healthy *)
    ixEStop_OK   AT %IX0.3 : BOOL;   (* NC: TRUE = healthy *)
    ixKM1_Fb     AT %IX0.4 : BOOL;   (* NO: TRUE = contactor closed *)
    ixAck        AT %IX0.5 : BOOL;
    ixReset      AT %IX0.6 : BOOL;
    ixLampTest   AT %IX0.7 : BOOL;

    qKM1         AT %QX0.0 : BOOL;
    qLampRun     AT %QX0.1 : BOOL;
    qLampReady   AT %QX0.2 : BOOL;
    qLampAlarm   AT %QX0.3 : BOOL;
    qHorn        AT %QX0.4 : BOOL;

    (* State machine *)
    eState       : E_Motor_State := ST_STOPPED;

    (* Edge detection *)
    rtStart      : R_TRIG;
    rtAck        : R_TRIG;
    rtReset      : R_TRIG;

    (* Timers *)
    tFbStart     : TON;   (* start confirmation timeout *)
    tFbStop      : TON;   (* stuck-contactor detection *)
    tMinOff      : TON;   (* anti-short-cycle *)
    tFlashA      : TON;
    tFlashB      : TON;
    xBlink       : BOOL;

    (* Conditions and alarms *)
    xStopOK      : BOOL;
    xPermissive  : BOOL;
    xAlmOvl      : BOOL;
    xAlmEStop    : BOOL;
    xAlmNoStart  : BOOL;
    xAlmStuck    : BOOL;
    xAlmActive   : BOOL;   (* any latched alarm *)
    xCondPresent : BOOL;   (* any alarm condition still physically present *)
    xHornSilenced: BOOL;
    xRunCmd      : BOOL;

    (* Maintenance counters *)
    tRunTime     : TON;
    ctStarts     : CTU;
    diRunSeconds : DINT;
END_VAR

(* ---------- 1. Flash clock, about 1 Hz ---------- *)
tFlashA(IN := NOT tFlashB.Q, PT := T_STATE_FLASH);
tFlashB(IN := tFlashA.Q,     PT := T_STATE_FLASH);
xBlink := tFlashA.Q;

(* ---------- 2. Edge detection ---------- *)
rtStart(CLK := ixStart);
rtAck(CLK   := ixAck);
rtReset(CLK := ixReset);

(* ---------- 3. Permissives ---------- *)
xStopOK     := ixStop;                                (* NC wiring: TRUE = healthy *)
xPermissive := ixStop AND ixOvl_OK AND ixEStop_OK;

(* ---------- 4. Alarm condition presence ---------- *)
xCondPresent := (NOT ixOvl_OK) OR (NOT ixEStop_OK)
                OR (xAlmNoStart AND NOT ixKM1_Fb AND FALSE)   (* placeholder: see note below *)
                OR (xAlmStuck AND ixKM1_Fb);

(* ---------- 5. Alarm latching ---------- *)
IF NOT ixOvl_OK   THEN xAlmOvl   := TRUE; END_IF
IF NOT ixEStop_OK THEN xAlmEStop := TRUE; END_IF

(* Failed to start: feedback missing while the start sequence is active *)
tFbStart(IN := (eState = ST_STARTING) AND NOT ixKM1_Fb, PT := T_FB_START);
IF tFbStart.Q THEN xAlmNoStart := TRUE; END_IF

(* Contactor stuck: feedback present while the command is off, outside of a normal stop *)
tFbStop(IN := (NOT qKM1) AND ixKM1_Fb, PT := T_FB_STOP);
IF tFbStop.Q THEN xAlmStuck := TRUE; END_IF

xAlmActive := xAlmOvl OR xAlmEStop OR xAlmNoStart OR xAlmStuck;

(* ---------- 6. Reset: only when physical conditions are clear ---------- *)
IF rtReset.Q
   AND ixOvl_OK AND ixEStop_OK
   AND NOT (ixKM1_Fb AND NOT qKM1)       (* contactor must not be stuck closed *)
THEN
    xAlmOvl      := FALSE;
    xAlmEStop    := FALSE;
    xAlmNoStart  := FALSE;
    xAlmStuck    := FALSE;
END_IF

(* ---------- 7. Horn silence (acknowledge) ---------- *)
IF rtAck.Q THEN
    xHornSilenced := TRUE;
END_IF
IF NOT xAlmActive THEN
    xHornSilenced := FALSE;                   (* re-arm for the next alarm *)
END_IF

(* ---------- 8. Anti-short-cycle timer ---------- *)
tMinOff(IN := NOT qKM1, PT := T_MIN_OFF);

(* ---------- 9. State machine ---------- *)
CASE eState OF
    ST_STOPPED:
        IF xAlmActive THEN
            eState := ST_FAULT;
        ELSIF rtStart.Q AND xPermissive AND tMinOff.Q THEN
            eState := ST_STARTING;
        END_IF

    ST_STARTING:
        IF (NOT xPermissive) OR xAlmActive THEN
            eState := ST_FAULT;
        ELSIF ixKM1_Fb THEN
            eState := ST_RUNNING;
        END_IF

    ST_RUNNING:
        IF xAlmActive OR (NOT ixOvl_OK) OR (NOT ixEStop_OK) THEN
            eState := ST_FAULT;
        ELSIF NOT ixStop THEN
            eState := ST_STOPPED;             (* normal stop *)
        ELSIF NOT ixKM1_Fb THEN
            xAlmNoStart := TRUE;              (* feedback lost while running *)
            eState := ST_FAULT;
        END_IF

    ST_FAULT:
        IF (NOT xAlmActive) THEN
            eState := ST_STOPPED;             (* never jumps straight to run: new Start required *)
        END_IF
END_CASE

(* ---------- 10. Run command (single assignment point) ---------- *)
xRunCmd := (eState = ST_STARTING) OR (eState = ST_RUNNING);
qKM1    := xRunCmd AND xPermissive;           (* extra permissive gate in the same scan *)

(* ---------- 11. Maintenance counters ---------- *)
ctStarts(CU := rtStart.Q AND (eState = ST_STARTING), RESET := FALSE, PV := 999999);

tRunTime(IN := (eState = ST_RUNNING), PT := T#1s);
IF tRunTime.Q THEN
    diRunSeconds := diRunSeconds + 1;
    tRunTime(IN := FALSE);                    (* restart one-second tick *)
END_IF

(* ---------- 12. Indicator and horn outputs ---------- *)
qLampRun   := (eState = ST_RUNNING) OR ixLampTest;
qLampReady := ((eState = ST_STOPPED) AND xPermissive AND tMinOff.Q) OR ixLampTest;

IF xAlmActive AND NOT xHornSilenced THEN
    qLampAlarm := xBlink;                     (* unacknowledged: flashing *)
ELSE
    qLampAlarm := xAlmActive OR ixLampTest;   (* acknowledged: steady *)
END_IF

qHorn := xAlmActive AND (NOT xHornSilenced) AND (NOT ixLampTest);
END_PROGRAM
```

> **Implementation note on step 4:** the `xCondPresent` expression above is intentionally simplified for readability and is not used to gate any output in this listing. In your own implementation, either remove it or define it explicitly from the specific conditions you want to display (for example on an HMI). The authoritative reset gating is the compound condition in step 6.

#### Design notes on the code

- **Single assignment of `qKM1`:** the coil output is written in exactly one place. Writing a physical output from several program locations makes the last write win and is a frequent source of hard-to-trace faults.
- **Permissives are applied twice:** the state machine drops to `ST_FAULT` on a lost permissive, and the output line also ANDs `xPermissive` so the coil drops in the same scan even before the state variable changes.
- **No automatic restart:** `ST_FAULT` exits only to `ST_STOPPED`, and `ST_STOPPED` requires a fresh rising edge on Start. This satisfies R7 and R8, because the state variable initializes to `ST_STOPPED` and is not retentive.
- **Stop is checked inside the permissive:** while Stop is held, `xPermissive` is FALSE, so Start cannot energize the motor. This is the PLC equivalent of stop-dominant ladder logic.
- **Failed-start timer:** `tFbStart` runs only while the state is `ST_STARTING` and feedback is absent, so a normal start that confirms in time never accumulates time toward the alarm.
- **Edge-triggered Start:** `R_TRIG` on Start prevents a held or stuck Start button from re-starting the motor immediately after a fault is cleared.
- **Lost-feedback alarm reuse:** the running-state feedback-loss case reuses `xAlmNoStart` for brevity. A production design would define a separate alarm for it so the operator can tell the cases apart.
- **Retentive memory:** do not declare `eState` or the alarm latches as retentive unless your design explicitly handles the power-up case. Alarm history, run hours, and start counts are typical candidates for retentive storage.

---

### Ladder Logic Implementation

The same behavior can be expressed as ladder rungs. Tag names match the I/O table.

#### Rung 1: Start/stop seal-in with permissives

```text
|--+--[ ixStart ]--+--[ ixStop ]--[ ixOvl_OK ]--[ ixEStop_OK ]--[/ xAlmLatch ]--[ tMinOff.Q ]--( xRun )--|
|                |
   +--[ xRun ]------+
```

The anti-short-cycle contact `tMinOff.Q` is placed in series, so it also affects the seal-in path. In practice, put the anti-short-cycle contact in series with the **Start branch only** if you do not want it to drop a running motor. A running motor has `qKM1` ON, so `tMinOff` (which times while `qKM1` is OFF) resets to FALSE and would drop the seal-in. The corrected form is:

```text
|--+--[ ixStart ]--[ tMinOff.Q ]--+--[ ixStop ]--[ ixOvl_OK ]--[ ixEStop_OK ]--[/ xAlmLatch ]--( xRun )--|
|                               |
   +--[ xRun ]---------------------+
```

#### Rung 2: Overload alarm latch

```text
|--+--[/ ixOvl_OK ]--+--------------------------------------------( xAlmOvl )--|
|                  |
   +--[ xAlmOvl ]-----+--[/ ixReset ]--[ ixOvl_OK ]--(see note)
```

A cleaner and more common form uses set/reset coils:

```text
|--[/ ixOvl_OK ]-------------------------------------------( S xAlmOvl )--|
|--[ ixReset ]--[ ixOvl_OK ]--------------------------------( R xAlmOvl )--|
```

The reset rung includes `[ ixOvl_OK ]` so Reset has no effect while the overload contact is still open. Place the Set rung **after** the Reset rung so that a persistent fault wins in the same scan.

#### Rung 3: Combined alarm and horn silence

```text
|--[ xAlmOvl ]--+--( xAlmActive )--|
|--[ xAlmNoStart ]--+
|--[ xAlmStuck ]----+

|--[ ixAck ]--[ xAlmActive ]-------------------------------( S xHornSilenced )--|
|--[/ xAlmActive ]-------------------------------------------( R xHornSilenced )--|
```

#### Rung 4: Failed-to-start and stuck-contactor timers

```text
|--[ qKM1 ]--[/ ixKM1_Fb ]-----------------------[ TON tFbStart  PT=2s ]--|
|--[ tFbStart.DN ]--------------------------------------------( S xAlmNoStart )--|

|--[/ qKM1 ]--[ ixKM1_Fb ]-----------------------[ TON tFbStop   PT=2s ]--|
|--[ tFbStop.DN ]---------------------------------------------( S xAlmStuck )--|
```

#### Rung 5: Outputs

```text
|--[ xRun ]--[ ixStop ]--[ ixOvl_OK ]--[ ixEStop_OK ]-------( qKM1 )--|
|--[ ixKM1_Fb ]--+------------------------------------------( qLampRun )--|
|--[ ixLampTest ]+

|--[ xAlmActive ]--[/ xHornSilenced ]--[/ ixLampTest ]-----( qHorn )--|

|--[ xAlmActive ]--[/ xHornSilenced ]--[ xBlink ]--+--------( qLampAlarm )--|
|--[ xAlmActive ]--[ xHornSilenced ]---------------+
|--[ ixLampTest ]-----------------------------------+
```

**Key Points**

- Ladder logic is scanned top to bottom and left to right. Rung order matters for latch and reset pairs: a later rung overrides an earlier one in the same scan.
- Driving a lamp from `ixKM1_Fb` (the real contactor state) rather than from `xRun` makes the lamp report the actual machine condition. A lamp driven from the command alone could show "running" while the contactor failed to close.
- Verify the exact instruction names (OTL/OTU in Allen-Bradley, S/R coils in Siemens) for your platform.

---

### Overload Protection Fundamentals

A thermal overload relay models motor winding heating using a bimetallic strip or electronic equivalent, and trips on the cumulative effect of sustained current above the rated value. Its trip behavior is described by a **trip class** (for example Class 10, 20, or 30), which indicates the maximum time to trip at 600% of the set current.

**Typical setting procedure**

1. Read the motor's full-load current (FLA) from the nameplate.
2. Set the overload relay dial to the nameplate FLA (adjusting for service factor and local code requirements).
3. Select a trip class that suits the load's starting time. High-inertia loads such as fans may need Class 20 or 30 so the relay does not trip during a normal start.
4. Choose manual or automatic reset according to the risk. Automatic reset on a motor that can restart on its own is a hazard, and the program's no-restart logic is essential in that case.

**Approximate full-load current estimate (three-phase)**

$$I_{FL} = \frac{P \times 1000}{\sqrt{3} \times V \times \eta \times \cos\varphi}$$

where $P$ is shaft power in kW, $V$ is line voltage in volts, $\eta$ is efficiency, and $\cos\varphi$ is the power factor.

**Example:** $P = 7.5$ kW, $V = 400$ V, $\eta = 0.90$, $\cos\varphi = 0.85$:

$$I_{FL} = \frac{7.5 \times 1000}{1.732 \times 400 \times 0.90 \times 0.85} = \frac{7500}{530.0} \approx 14.2 \text{ A}$$

Always use the nameplate value for the actual setting. The formula is an estimate for planning only.

**Key Points**

- The PLC alarm is a **notification and interlock**, not the protective element. The overload relay (or a motor protection circuit breaker or electronic motor protection relay) provides the actual protection.
- Do not defeat the overload relay in software. The PLC should only observe its contact and respond by stopping and alarming.
- Motors that frequently trip on overload point to a mechanical, electrical, or process issue and should be investigated rather than repeatedly reset.

---

### Example

**Scenario:** The motor is stopped and ready. The operator starts it, a jam causes an overload trip, the operator silences the horn, clears the jam, resets the alarm, and starts the motor again.

**Walk-through**

1. **Ready:** `ST_STOPPED`. White lamp ON, no alarm. `tMinOff.Q` is TRUE because `qKM1` has been off for more than 10 s.
2. **Start:** The operator presses Start. `rtStart.Q` pulses, permissives are TRUE, so `eState` becomes `ST_STARTING` and `qKM1` turns ON.
3. **Confirmation:** The contactor closes and `ixKM1_Fb` becomes TRUE within a fraction of a second, so `eState` becomes `ST_RUNNING`. The green lamp lights and the white lamp turns off.
4. **Jam and trip:** After some minutes the load jams, current rises, and `F1` trips. `ixOvl_OK` goes FALSE. In the same scan, `xAlmOvl` latches, `xPermissive` goes FALSE, and `qKM1` drops. Next scan: `eState` becomes `ST_FAULT`.
5. **Alarm annunciation:** The horn sounds and the red lamp flashes. The green lamp goes OFF.
6. **Acknowledge:** The operator presses Ack. `xHornSilenced` is set, so the horn stops and the red lamp becomes steady.
7. **Clear the cause:** The operator removes the jam and, after the relay cools, resets the overload relay if it is manual-reset. `ixOvl_OK` returns to TRUE.
8. **Reset:** The operator presses Reset. With the overload contact closed and the contactor not stuck, `xAlmOvl` clears, `xAlmActive` goes FALSE, and `eState` moves to `ST_STOPPED`. The red lamp goes OFF and the white lamp turns ON. The motor does **not** start by itself.
9. **Restart:** The operator presses Start. A new `rtStart.Q` pulse is required, and the motor starts again.

**Output (expected signal trace)**

| Event | `ixOvl_OK` | `qKM1` | Run lamp | Alarm lamp | Horn | State |
| --- | --- | --- | --- | --- | --- | --- |
| Ready | TRUE | OFF | OFF | OFF | OFF | `ST_STOPPED` |
| Running | TRUE | ON | ON | OFF | OFF | `ST_RUNNING` |
| Overload trip | FALSE | OFF | OFF | Flashing | ON | `ST_FAULT` |
| Acknowledged | FALSE | OFF | OFF | Steady | OFF | `ST_FAULT` |
| Cause cleared | TRUE | OFF | OFF | Steady | OFF | `ST_FAULT` |
| Reset accepted | TRUE | OFF | OFF | OFF | OFF | `ST_STOPPED` |
| Restart | TRUE | ON | ON | OFF | OFF | `ST_RUNNING` |

---

### Timing Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 330" width="680" height="330" font-family="sans-serif">
<title>Overload Trip and Recovery Timing (svg_diagram)</title>
<text x="340" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Overload Trip and Recovery Timing (svg_diagram)</text>

<text x="115" y="58" text-anchor="end" font-size="11" fill="currentColor">Start PB</text>

<text x="115" y="108" text-anchor="end" font-size="11" fill="currentColor">Overload OK</text>

<text x="115" y="158" text-anchor="end" font-size="11" fill="currentColor">qKM1 (coil)</text>

<text x="115" y="208" text-anchor="end" font-size="11" fill="currentColor">Horn</text>

<text x="115" y="258" text-anchor="end" font-size="11" fill="currentColor">Alarm lamp</text>

<polyline points="125,70 160,70 160,50 180,50 180,70 540,70 540,50 560,50 560,70 650,70" fill="none" stroke="#2e7dd3" stroke-width="2" />
<polyline points="125,100 300,100 300,120 480,120 480,100 650,100" fill="none" stroke="#d3822e" stroke-width="2" />
<polyline points="125,170 160,170 160,150 300,150 300,170 560,170 560,150 650,150" fill="none" stroke="#2e9e4f" stroke-width="2" />
<polyline points="125,220 300,220 300,200 360,200 360,220 650,220" fill="none" stroke="#d33a3a" stroke-width="2" />
<polyline points="125,270 300,270 300,250 360,250 360,252 380,252 380,250 400,250 400,252 420,252 420,250 440,250 440,252 460,252 460,250 500,250 500,270 650,270" fill="none" stroke="#d33a3a" stroke-width="2" stroke-dasharray="4 2" />
<line x1="125" y1="290" x2="650" y2="290" stroke="currentColor" stroke-width="1" />
<text x="160" y="308" text-anchor="middle" font-size="10" fill="currentColor">Start</text>
<text x="300" y="308" text-anchor="middle" font-size="10" fill="currentColor">Trip</text>
<text x="360" y="308" text-anchor="middle" font-size="10" fill="currentColor">Ack</text>
<text x="480" y="308" text-anchor="middle" font-size="10" fill="currentColor">Cleared</text>
<text x="500" y="308" text-anchor="middle" font-size="10" fill="currentColor">Reset</text>
<text x="560" y="308" text-anchor="middle" font-size="10" fill="currentColor">Restart</text>
</svg>

The diagram is schematic (not to scale). The coil drops at the moment of the overload trip and does not return when the overload contact recovers or when Reset is pressed. Only a new Start pulse energizes it again. The horn is silenced by Ack while the alarm lamp stays on until Reset.

---

### Extensions

#### Jog and local/remote selection

Add a Jog pushbutton that energizes the contactor only while held (no seal-in), and a Local/Remote selector that chooses between hardwired pushbuttons and a remote command (for example from an HMI or SCADA). Keep Stop, E-stop, and overload permissives active in all modes.

#### HMI and SCADA integration

Expose the following tags for monitoring: `eState`, individual alarm bits, `diRunSeconds`, start count, and the feedback status. Use separate command bits for remote Start and Stop, and apply the same edge-detection and permissive logic to them.

#### Star-delta or soft-starter extension

Replace the single contactor with a star-delta sequence (main, star, and delta contactors with a changeover timer and an electrical or mechanical interlock) or a soft starter with its own run and fault signals. The state machine gains additional states, and the failed-to-start supervision applies to each contactor.

#### Motor current monitoring

With an analog current input, add a high-current warning threshold below the overload trip point and a low-current (loss-of-load) alarm to detect conditions such as a broken belt or dry-running pump. Add filtering and a start-up inhibit window to avoid nuisance alarms [Inference: suitable thresholds and delays depend on the load].

```pascal
(* Illustrative scaling of a 4-20 mA current transducer input *)
VAR
    iRawCurrent : INT;    (* AT %IW0, raw counts, 0..27648 on many Siemens-style modules *)
    rAmps       : REAL;
END_VAR

rAmps := INT_TO_REAL(iRawCurrent) / 27648.0 * 20.0;   (* example: 0..20 A full scale *)
```

Raw count ranges and scaling differ between vendors, so consult the analog module's data sheet.

---

### Testing and Commissioning

#### Recommended workflow

1. Write the requirements and complete the I/O list before programming.
2. Implement the logic in a simulator or software PLC and test it using simulated inputs.
3. Bench-test with the PLC, input switches, and indicator lamps, without the motor connected.
4. Test the control circuit with the power circuit isolated (or the motor disconnected), confirming contactor operation and feedback wiring.
5. Perform an initial run on the real motor only after the wiring, overload setting, and rotation direction have been verified by a qualified person.

#### Test plan

| Test | Procedure | Expected result |
| --- | --- | --- |
| T1 Normal start | Press Start with all permissives healthy | `qKM1` ON, green lamp ON after feedback |
| T2 Normal stop | Press Stop while running | `qKM1` OFF immediately, white lamp ON after 10 s |
| T3 Stop priority | Hold Stop and press Start | Motor does not start |
| T4 Stop wire break | Disconnect the Stop NC wire | Treated as Stop; motor cannot start |
| T5 Overload trip | Open the overload contact while running | `qKM1` drops, horn ON, red lamp flashing |
| T6 Acknowledge | Press Ack during the alarm | Horn OFF, red lamp steady, alarm still latched |
| T7 Reset blocked | Press Reset with the overload contact still open | Alarm remains latched |
| T8 Reset accepted | Close the overload contact, press Reset | Alarm clears, motor stays OFF |
| T9 No auto-restart | Hold Start during the reset | Motor does not start; a new Start press is required |
| T10 Power-loss restart | Cycle PLC power while running | Motor remains stopped on power-up |
| T11 E-stop | Open the E-stop circuit while running | Coil drops; alarm latches; reset only after release |
| T12 Failed to start | Disconnect the feedback contact, press Start | Failed-to-start alarm after 2 s, coil removed |
| T13 Contactor stuck | Force feedback TRUE while the coil is OFF (simulator only) | Stuck alarm after 2 s |
| T14 Anti-short-cycle | Stop, then press Start within 10 s | Start ignored until 10 s have elapsed |
| T15 Lamp test | Hold Lamp Test | All lamps ON, horn silent |
| T16 Counters | Perform several starts and runs | Start count and run seconds increment correctly |

**Key Points**

- Use the PLC's trace or data-logging function to confirm the timing of the coil drop relative to the overload input.
- Forcing I/O is acceptable in simulation. On live equipment, force only under a controlled procedure with the motor safely isolated.
- Scan time is typically small compared with the 2 s and 10 s timers, but behavior varies by CPU and task configuration [Inference].

---

### Common Pitfalls

- **Wiring Stop or overload as NO:** a broken wire then silently removes protection. Use NC contacts for every stop-type and protective input.
- **Placing the Stop contact only in the Start branch:** the seal-in path would bypass it. Stop must be in series with the entire seal-in expression.
- **Using a retentive run bit:** after a power cycle the motor may restart unexpectedly. Keep the run state non-retentive or force it OFF at start-up.
- **Allowing Reset to also restart the motor:** reset must only clear alarms. A separate, fresh Start edge is required.
- **Resetting an alarm while the condition persists:** the alarm then flickers or masks an active fault. Gate Reset on the healthy condition.
- **Writing `qKM1` in multiple places:** the last write wins, creating hidden behavior. Assign each output once.
- **Skipping contactor feedback:** the PLC cannot detect a welded contact or a coil that failed to pull in.
- **Treating the PLC as the E-stop:** emergency stop must act through hardwired or certified safety circuits.
- **Anti-short-cycle contact in the seal-in path:** a timer that measures the off time resets while the motor runs and would drop the seal-in. Place it only in the Start branch.
- **Ignoring thermal recovery:** an overload relay needs time to cool. Repeated rapid resets can damage the motor.

---

### Capstone Deliverables Checklist

- Requirements document with traceable requirement IDs
- Single-line power diagram and control schematic including the hardwired E-stop chain
- I/O list with addresses, contact types, and wiring notes
- State diagram and state/output table
- Commented source code (Structured Text and/or ladder)
- Overload relay setting calculation with nameplate data and assumptions
- Alarm philosophy table (trigger, latch, acknowledge, reset)
- Test plan with recorded results
- HMI or indicator panel screenshots showing normal, alarm, and acknowledged states
- Short risk assessment describing what the design does and does not protect against

---

**Conclusion**

A motor start/stop circuit with an overload alarm teaches the foundations of practical PLC control: seal-in logic with stop dominance, fail-safe NC wiring, a clear separation between hardwired protection and PLC supervision, and disciplined alarm handling with separate acknowledge and reset actions. Adding contactor feedback supervision, an explicit no-restart rule, and anti-short-cycle timing turns a simple textbook rung into a robust starter that behaves predictably under faults and power loss. The same patterns scale to larger drives, multi-motor sequences, and HMI-integrated machines.

**Related Topics**

- Seal-in, set/reset, and edge-triggered latching techniques compared
- Alarm management concepts (ISA-18.2 and EEMUA 191 alarm philosophy)
- Star-delta and reversing motor starter interlocks
- Soft starters and variable frequency drive control through PLC I/O and fieldbus
- Motor protection relays and electronic overload devices
- Functional safety for emergency stop circuits (IEC 60204-1, ISO 13849-1, IEC 62061)
- Analog input scaling and motor current monitoring
- Predictive maintenance using run hours, start counts, and current trends
- HMI and SCADA design for motor control centers
- Retentive memory and power-up behavior in PLC programs
- Sequential Function Chart (SFC) implementation of a motor starter