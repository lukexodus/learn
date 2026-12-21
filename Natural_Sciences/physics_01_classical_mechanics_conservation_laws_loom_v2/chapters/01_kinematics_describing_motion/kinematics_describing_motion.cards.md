---
deck: Learning::physics_01_classical_mechanics_conservation_laws
tags: [weave, ch01]
status: draft
---

<!-- anki-mod: 1797831051 -->
<!-- anki-hash: 12880790ca -->
<!-- anki-id: 1797831051578 -->
<!-- status: approved -->
Q: [Kinematics / Displacement] Why does a fixed shift of the origin leave displacement $\Delta\vec r = \vec r_f - \vec r_i$ unchanged?
A: Both positions shift by the same amount, so the shift cancels in the subtraction.
Extra: This is why displacement is frame-origin independent while position is not.
---
<!-- anki-mod: 1797831051 -->
<!-- anki-hash: 04d0c69a86 -->
<!-- anki-id: 1797831051708 -->
<!-- status: approved -->
Q: [Kinematics / Displacement vs Distance] A runner completes one 400 m lap and returns to the start. Contrast their displacement with the distance travelled.
A: Displacement is 0 m; distance travelled is 400 m.
Extra: Displacement depends only on the endpoints; distance sums every step along the route, so it is at least $|\Delta\vec r|$.
---
<!-- anki-mod: 1797831051 -->
<!-- anki-hash: 5317a87506 -->
<!-- anki-id: 1797831051832 -->
<!-- status: approved -->
Q: [Kinematics / Position sign] An object moves from $x=-5$ m to $x=-2$ m. Is it moving backwards because its position is negative?
A: No. It moves in the $+x$ direction, since $\Delta x = +3$ m.
Extra: The sign of position says which side of the origin it is on; the sign of displacement or velocity says which way it moves.
---
<!-- anki-mod: 1797831051 -->
<!-- anki-hash: 95100a3f2b -->
<!-- anki-id: 1797831051965 -->
<!-- status: approved -->
Q: [Kinematics / Particle model] When does treating an object as a single dot (particle) stop being valid?
A: When the object's size, shape, or turning affects the answer.
Extra: The particle model discards everything except location, so any effect that depends on orientation or extent is lost.
---
<!-- anki-mod: 1797831052 -->
<!-- anki-hash: 7ea664c87e -->
<!-- anki-id: 1797831052084 -->
<!-- status: approved -->
Q: [Kinematics / Graph calculus] How are the $x$–$t$, $v$–$t$, and $a$–$t$ graphs linked, and why are slope and area "reverse operations"?
A: Slope of $x$–$t$ gives $v$ and slope of $v$–$t$ gives $a$; signed area under $a$–$t$ gives $\Delta v$ and under $v$–$t$ gives $\Delta x$.
Extra: Rate-of-change and accumulation undo each other, like differentiation and integration.
---
<!-- anki-mod: 1797831052 -->
<!-- anki-hash: 95824e3d80 -->
<!-- anki-id: 1797831052202 -->
<!-- status: approved -->
Q: [Kinematics / Velocity and acceleration signs] How do you tell from the signs of $v$ and $a$ alone whether an object is speeding up or slowing down?
A: Same sign means speeding up; opposite signs means slowing down.
Extra: Acceleration along the velocity adds to speed; acceleration against it subtracts from speed.
---
<!-- anki-mod: 1797831052 -->
<!-- anki-hash: 02db8b5d3c -->
<!-- anki-id: 1797831052333 -->
<!-- status: approved -->
Q: [Kinematics / Acceleration misconception] An object has $v<0$ and $a<0$. Is "negative $a$" slowing it down?
A: No. It is speeding up in the negative direction.
Extra: Slowing down requires $a$ opposite to $v$, not merely negative.
---
<!-- anki-mod: 1797831052 -->
<!-- anki-hash: a33ac8c640 -->
<!-- anki-id: 1797831052460 -->
<!-- status: approved -->
Q: [Kinematics / Acceleration vs speed] A jet cruises at constant velocity. Why does faster not mean more acceleration here?
A: Acceleration is the rate of change of velocity, and constant velocity gives $a=0$ at any speed.
Extra: Acceleration measures how velocity changes, not how large it is.
---
<!-- anki-mod: 1797831052 -->
<!-- anki-hash: d8c7af6c31 -->
<!-- anki-id: 1797831052586 -->
<!-- status: approved -->
Q: [Kinematics / Zero velocity] A cart momentarily stops at the top of a ramp with $a=-2\ \text{m/s}^2$. Why is $a\neq 0$ even though $v=0$?
A: $v=0$ is only an instant; velocity is still changing, so the slope of $v$–$t$ is nonzero.
Extra: Acceleration depends on $\Delta v/\Delta t$, not on the current value of $v$.
---
<!-- anki-mod: 1797831052 -->
<!-- anki-hash: 77a9d98d85 -->
<!-- anki-id: 1797831052712 -->
<!-- status: approved -->
Q: [Kinematics / Averaging boundary] Why can a long-interval average velocity or acceleration hide a reversal in motion?
A: The average only compares endpoints, so changes of direction inside the interval cancel out.
Extra: Shrink the window to get instantaneous values.
---
<!-- anki-mod: 1797831052 -->
<!-- anki-hash: b265efe9cd -->
<!-- anki-id: 1797831052832 -->
<!-- status: approved -->
Q: [Kinematics / Constant acceleration] Starting from a single straight $v$–$t$ line, how do the three constant-acceleration relations arise?
A: Slope gives $v=v_0+at$, area (trapezium) gives $\Delta x$, and eliminating $t$ gives $v^2=v_0^2+2a\,\Delta x$.
Extra: Because the line is straight, slope is the same everywhere and the area is a trapezium.
---
<!-- anki-mod: 1797831052 -->
<!-- anki-hash: 52582ff016 -->
<!-- anki-id: 1797831052986 -->
<!-- status: approved -->
Q: [Kinematics / Problem strategy] A problem gives distance, asks for time, and the final velocity is unknown. What should you find first and why?
A: Find the final velocity $v$ first, then solve for $t$.
Extra: $v^2=v_0^2+2a\,\Delta x$ needs no time, so it unlocks the unknown that the time equations require.
---
<!-- anki-mod: 1797831055 -->
<!-- anki-hash: 206b2f7c2e -->
<!-- anki-id: 1797831055825 -->
<!-- status: approved -->
Q: [Kinematics / Staged motion] Why must "then brakes" or "then cruises" problems be split into stages instead of using one equation throughout?
A: The constant-acceleration relations hold only while $a$ is the same at every instant.
Extra: A change in acceleration starts a new straight line on the $v$–$t$ graph, so each stage needs its own relations with its own $v_0$.
---
<!-- anki-mod: 1797831055 -->
<!-- anki-hash: 7f1db81f3c -->
<!-- anki-id: 1797831055983 -->
<!-- status: approved -->
Q: [Kinematics / Scaling] A car brakes at a fixed deceleration. If its initial speed doubles, how does stopping distance change, and why?
A: It becomes four times as large.
Extra: From $v^2=v_0^2+2a\,\Delta x$ with $v=0$, $\Delta x\propto v_0^2$.
---
<!-- anki-mod: 1797831056 -->
<!-- anki-hash: 49cfa002a2 -->
<!-- anki-id: 1797831056104 -->
<!-- status: approved -->
Q: [Kinematics / Braking error] Why does running a braking calculation past the moment the object stops give a wrong answer?
A: The equations would carry on to negative velocity, as if the object reversed, but real braking ends at $v=0$.
Extra: Compute the stopping time first and end the stage there.
---
<!-- anki-mod: 1797831056 -->
<!-- anki-hash: ef4f9174d5 -->
<!-- anki-id: 1797831056226 -->
<!-- status: approved -->
Q: [Kinematics / Square-root trap] When solving $v^2=v_0^2+2a\,\Delta x$ for $v$, why is automatically taking the positive root risky?
A: The squared equation loses the sign of $v$, so the direction of motion must be checked separately.
Extra: Decide the sign from the physical situation, such as the object moving down or heading back.
---
<!-- anki-mod: 1797831056 -->
<!-- anki-hash: c2ece6dc77 -->
<!-- anki-id: 1797831056359 -->
<!-- status: approved -->
Q: [Kinematics / Free fall] With up as positive, why is $a=-g$ in every phase of free fall, including the instant at the top?
A: Gravity is the only influence and acts downward with constant magnitude, regardless of the object's velocity.
Extra: Only $v$ changes sign across the flight; $a$ does not.
---
<!-- anki-mod: 1797831056 -->
<!-- anki-hash: f8ba762027 -->
<!-- anki-id: 1797831056485 -->
<!-- status: approved -->
Q: [Kinematics / Apex] At the apex of a vertical throw, what are $v$ and $a$?
A: $v=0$ and $a=-9.8\ \text{m/s}^2$.
Extra: The apex is where the straight $v$–$t$ line crosses zero, not where acceleration vanishes.
---
<!-- anki-mod: 1797831056 -->
<!-- anki-hash: b7b3f09b08 -->
<!-- anki-id: 1797831056602 -->
<!-- status: approved -->
Q: [Kinematics / Free-fall boundary] Name the conditions under which $a=-9.8\ \text{m/s}^2$ and the free-fall equations hold.
A: Negligible air resistance, heights small compared with Earth's radius, and only between release and impact.
Extra: Drag would make $a$ depend on $v$, and large heights would change $g$.
---
<!-- anki-mod: 1797831056 -->
<!-- anki-hash: c36f71c768 -->
<!-- anki-id: 1797831056730 -->
<!-- status: approved -->
Q: [Kinematics / Free-fall setup] What one-line test should you apply before using a free-fall equation?
A: Ask which way is positive, what $v_0$ is with its sign, and what is known at the instant of interest.
Extra: Most free-fall errors are sign errors from skipping one of these three.
---
<!-- anki-mod: 1797831056 -->
<!-- anki-hash: b1427b146d -->
<!-- anki-id: 1797831056860 -->
<!-- status: approved -->
Q: [Kinematics / Projectiles] A projectile is launched at angle $\theta$ above horizontal with speed $v_0$. What goes into the horizontal and vertical tables?
A: Horizontal uses $v_0\cos\theta$; vertical uses $v_0\sin\theta$.
Extra: The full launch speed belongs to neither table, because it mixes both directions.
---
<!-- anki-mod: 1797831056 -->
<!-- anki-hash: 5ba9a118bc -->
<!-- anki-id: 1797831056990 -->
<!-- status: approved -->
Q: [Kinematics / Projectiles] Why does $v_x$ stay constant during a projectile's flight while $v_y$ changes?
A: Gravity acts only vertically and nothing pushes horizontally after release, so only the vertical velocity changes.
Extra: This is the one-sentence rebuild: gravity changes only the vertical velocity.
---
<!-- anki-mod: 1797831057 -->
<!-- anki-hash: 8f23e59bb6 -->
<!-- anki-id: 1797831057152 -->
<!-- status: approved -->
Q: [Kinematics / Projectile top] Why is it wrong to set the whole velocity to zero at the top of a projectile's path?
A: Only $v_y=0$ at the top; $v_x$ is unchanged and nonzero.
Extra: The speed at the top is $|v_x|$, which is the minimum speed of the flight.
---
<!-- anki-mod: 1797831057 -->
<!-- anki-hash: 2a35baec5b -->
<!-- anki-id: 1797831057285 -->
<!-- status: approved -->
Q: [Kinematics / Projectile link] What links the horizontal and vertical motions of a projectile so you can solve for one using the other?
A: They share a single clock, so the time of flight is the same in both tables.
Extra: Solve for $t$ from whichever direction has enough known quantities, then use it in the other.
---
<!-- anki-mod: 1797831057 -->
<!-- anki-hash: ca9b3cd9ae -->
<!-- anki-id: 1797831057439 -->
<!-- status: approved -->
Q: [Kinematics / Projectile translation] How do you translate "launched horizontally" and "hits the ground" into projectile table entries?
A: "Launched horizontally" means $v_{0y}=0$; "hits the ground" means a known $\Delta y$, with its sign.
Extra: Reading each phrase as one specific table entry avoids guessing.
---
<!-- anki-mod: 1797831057 -->
<!-- anki-hash: 96253cb2e9 -->
<!-- anki-id: 1797831057561 -->
<!-- status: approved -->
Q: [Kinematics / Projectile misconception] Why is it wrong to add a "forward push" force when explaining a projectile's horizontal motion after release?
A: After release nothing continues to push it forward; the horizontal velocity simply stays constant because there is no horizontal acceleration.
Extra: Constant $v_x$ needs no cause; only changes in velocity do.
---
<!-- anki-mod: 1797831057 -->
<!-- anki-hash: d920080042 -->
<!-- anki-id: 1797831057688 -->
<!-- status: approved -->
Q: [Kinematics / Circular motion] An object moves in a circle at constant speed. Why is its acceleration not zero?
A: Velocity is a vector; its direction keeps changing, so $\Delta\vec v\neq 0$.
Extra: Speed is the length of the velocity arrow, but acceleration tracks any change of the arrow, including direction.
---
<!-- anki-mod: 1797831057 -->
<!-- anki-hash: f59a070f2f -->
<!-- anki-id: 1797831057839 -->
<!-- status: approved -->
Q: [Kinematics / Circular motion] Why does the acceleration in uniform circular motion point inward?
A: In the small-step limit $\Delta\vec v$ is perpendicular to $\vec v$, and the velocity arrow turns toward the center.
Extra: With $\Delta\vec v\perp\vec v$ the speed stays the same while the direction changes.
---
<!-- anki-mod: 1797831057 -->
<!-- anki-hash: 45f36ae470 -->
<!-- anki-id: 1797831057967 -->
<!-- status: approved -->
Q: [Kinematics / Circular motion derivation] How does similarity of the velocity triangle and the position triangle give $a=v^2/r$?
A: $|\Delta v|/v = s/r$ with $s\approx v\Delta t$, so $|\Delta v|/\Delta t = v^2/r$.
Extra: Both triangles are isosceles with the same apex angle, so their side ratios match.
---
<!-- anki-mod: 1797831058 -->
<!-- anki-hash: 58098988ec -->
<!-- anki-id: 1797831058078 -->
<!-- status: approved -->
Q: [Kinematics / Circular scaling] If a car rounds a circular bend at double the speed on the same radius, what happens to its centripetal acceleration?
A: It becomes four times as large.
Extra: $a=v^2/r$, so $a\propto v^2$; doubling $r$ at fixed $v$ halves $a$.
---
<!-- anki-mod: 1797831058 -->
<!-- anki-hash: d6f9098aad -->
<!-- anki-id: 1797831058215 -->
<!-- status: approved -->
Q: [Kinematics / Circular motion misconception] If a whirled object is released, does it fly radially outward?
A: No. It leaves along the tangent, in the direction of its velocity at that instant.
Extra: Once released, nothing turns its velocity, so it continues in a straight line.
---
<!-- anki-mod: 1797831058 -->
<!-- anki-hash: 391ad937ad -->
<!-- anki-id: 1797831058332 -->
<!-- status: approved -->
Q: [Kinematics / Circular boundary] When the speed on a circular path is also changing, what extra piece of acceleration appears?
A: A tangential component along the velocity, in addition to the inward $v^2/r$ part.
Extra: Inward part changes direction; tangential part changes speed.
