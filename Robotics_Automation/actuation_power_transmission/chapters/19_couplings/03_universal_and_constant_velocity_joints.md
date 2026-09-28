## Universal and Constant Velocity Joints


### Overview

Universal joints (U-joints) and constant velocity (CV) joints transmit rotational motion and torque between two shafts whose axes intersect at an angle, accommodating significantly larger angular misalignment than the flexible couplings discussed under Flexible Couplings: Elastomeric and Metallic. Universal joints introduce a characteristic cyclic speed variation at operating angle, while CV joints are specifically engineered to eliminate this variation, making the choice between them dependent on whether true constant angular velocity output is required.

### Universal Joint (Cardan Joint) Construction

**Key Points**

- A single (simple) universal joint consists of two Y-shaped yokes, one on each shaft, connected by a cross-shaped center member (the spider or cross), with each yoke arm pivoting on a needle-bearing-supported trunnion of the cross.
- This construction allows the joint to transmit torque through a working angle while permitting the two shaft axes to intersect at that angle, but the cross-and-yoke geometry inherently produces non-uniform output rotation for a given constant input rotation.
- Universal joints are sized by manufacturer series (analogous in concept to chain's ANSI numbering) correlating physical dimensions to torque capacity, with trunnion bearing capacity typically the limiting factor.

### Diagram — Single Universal Joint

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 260" font-family="sans-serif">
<text x="260" y="24" font-size="16" text-anchor="middle" font-weight="bold">Single Universal (Cardan) Joint (svg_diagram)</text>
<line x1="40" y1="130" x2="200" y2="130" stroke="#333" stroke-width="8" />
<line x1="320" y1="130" x2="320" y2="200" stroke="#333" stroke-width="8" transform="rotate(-25 320 130)" />
<g transform="translate(260,130)">
<line x1="-40" y1="0" x2="40" y2="0" stroke="#c0392b" stroke-width="5" />
<line x1="0" y1="-40" x2="0" y2="40" stroke="#c0392b" stroke-width="5" transform="rotate(-25)" />
<circle cx="0" cy="0" r="6" fill="#333" />
</g>
<text x="130" y="160" font-size="12" text-anchor="middle">Input shaft/yoke</text>
<text x="420" y="160" font-size="12" text-anchor="middle">Output shaft/yoke</text>
<text x="260" y="200" font-size="12" text-anchor="middle" fill="#c0392b">Cross (spider)</text>
<text x="260" y="220" font-size="11" text-anchor="middle">Working angle β</text>
</svg>

### The Non-Constant Velocity Problem

For a single universal joint operating at shaft angle $\beta$, the relationship between input angle $\theta_1$ and output angular velocity is non-uniform:

$$\tan(\theta_2) = \frac{\tan(\theta_1)}{\cos(\beta)}$$

The instantaneous output-to-input angular velocity ratio varies cyclically (twice per revolution) as a function of input rotation angle and joint angle $\beta$, reaching maximum and minimum values given approximately by:

$$\left(\frac{\omega_2}{\omega_1}\right)_{max} = \frac{1}{\cos(\beta)}, \quad \left(\frac{\omega_2}{\omega_1}\right)_{min} = \cos(\beta)$$

**Key Points**

- This cyclic speed variation increases with joint angle $\beta$; at small angles (a few degrees) it is often negligible for many applications, but becomes significant torsional vibration/noise/wear source at larger angles.
- The variation occurs twice per shaft revolution, producing a second-order torsional excitation that can drive resonance in the connected drivetrain if not properly managed.

### Double (Dual) Universal Joint — Constant Velocity Cancellation

**Key Points**

- Two single universal joints connected by an intermediate shaft can cancel the cyclic velocity variation, producing an effectively constant output velocity, provided two specific geometric conditions are met.
- **Condition 1 (equal angles)**: The input shaft-to-intermediate-shaft angle must equal the intermediate-shaft-to-output-shaft angle.
- **Condition 2 (phased yokes)**: The intermediate shaft's yokes at each end must be phased (clocked) correctly — specifically, the two inboard yoke ears connecting to the intermediate shaft must lie in the same plane — so that the velocity acceleration/deceleration pattern introduced by the first joint is exactly canceled by the second.
- A double universal joint arrangement satisfying both conditions is sometimes termed a "constant velocity" arrangement built from simple joints, distinct from the dedicated CV joint mechanisms described below, though it achieves a similar practical outcome under the correct geometric setup.

### Diagram — Double Universal Joint Phasing

```mermaid
flowchart LR
    A[Input Shaft] -->|Angle B1| B[U-Joint 1]
    B --> C[Intermediate Shaft]
    C -->|Angle B2 = B1| D[U-Joint 2]
    D --> E[Output Shaft]
    F["Correct phasing: inboard yoke ears<br/>of intermediate shaft aligned in same plane"] -.-> C
    G["If B1 = B2 and phasing correct:<br/>output velocity variation cancels"] -.-> E
```

### Dedicated Constant Velocity Joint Types

**Key Points**

- **Rzeppa (ball-type) joint**: An outer race with curved grooves, an inner race with matching grooves, and a set of balls positioned in a cage that geometrically bisects the joint angle, ensuring the balls always transmit torque along a plane that maintains true constant velocity regardless of joint angle. Widely used in automotive front-wheel-drive axle shafts due to high angle capacity and smooth operation.
- **Tripod joint**: A three-legged (tripod) spider with roller bearings on each leg, engaging matching grooves in an outer housing; commonly used on the inboard end of automotive drive axles where some plunge (axial sliding) capability is also required alongside angular articulation.
- **Double-Cardan (DC) joint**: A compact packaged version of the double universal joint arrangement described above, with an internal centering mechanism to enforce the equal-angle bisection condition, achieving near-constant velocity in a single assembled unit rather than requiring separate manual phasing/angle-matching in the field.
- **Tracta joint**: An older, less common CV joint design using two interlocking forked yokes, largely superseded by Rzeppa and tripod designs in modern applications.

### CV Joint vs. Universal Joint Comparison

| Attribute | Simple Universal Joint | Double U-Joint (properly phased) | Dedicated CV Joint (Rzeppa/tripod) |
| --- | --- | --- | --- |
| Output velocity uniformity | Cyclic variation | Constant (if conditions met) | Constant (by design) |
| Max practical operating angle | Moderate (a few to ~20°+ depending on design) | Higher than single joint | High (up to 40°+ in some automotive designs) |
| Complexity/cost | Low | Moderate (requires correct setup) | Higher |
| Sensitivity to installation error | Low (angle magnitude matters, phasing not applicable) | High (requires precise angle-matching and phasing) | Low (self-contained mechanism) |
| Common applications | Industrial line shafts, agricultural PTO, moderate-angle drivetrains | Automotive/industrial drivelines needing CV behavior with simple joints | Automotive front-drive axles, high-angle articulating drives |

[Inference] Maximum practical operating angles vary substantially by specific product design, size, and manufacturer; the ranges above are broadly representative rather than universal limits, and manufacturer torque/angle capacity charts should govern final selection.

### Torque Capacity and Sizing Considerations

**Key Points**

- Universal joint torque capacity is primarily limited by trunnion needle-bearing load capacity, which decreases as operating angle increases (since angular articulation reduces the effective bearing life at a given torque due to oscillating loading).
- Manufacturers publish derating curves showing allowable torque as a function of both operating angle and rotational speed, since the second-order velocity variation described earlier also produces cyclic torque/acceleration loading on the joint and connected shafts, whose severity increases with both angle and speed.
- CV joint torque capacity is governed by ball/roller contact (Hertzian) stress limits within the joint, generally rated similarly across the joint's full angular range up to its maximum rated angle, unlike simple U-joints whose effective capacity is angle-dependent.

### Applications

**Key Points**

- **Universal joints**: Agricultural power take-off (PTO) shafts, industrial line shafts connecting misaligned equipment, steering columns, and general low-to-moderate speed drivelines where some torsional variation is acceptable or is damped elsewhere in the system.
- **Double universal joints (properly phased)**: Automotive and truck driveshafts historically and in many current designs, industrial applications requiring constant-velocity behavior without the cost of a dedicated CV joint.
- **Rzeppa/tripod CV joints**: Automotive front-wheel-drive and all-wheel-drive axle shafts almost universally in modern passenger vehicles, due to the combination of high angle capacity, smoothness, and compact packaging required at a steered, suspended wheel hub.

### Example — Single U-Joint Velocity Variation Check

A single universal joint operates at a 15° working angle driving a shaft at a constant 1000 rpm input speed.

1. Maximum output speed ratio: $1/\cos(15°) = 1/0.9659 \approx 1.0353$, giving a peak output speed of about 1035 rpm.
2. Minimum output speed ratio: $\cos(15°) \approx 0.9659$, giving a minimum output speed of about 966 rpm.
3. The output shaft therefore cyclically varies between approximately 966 and 1035 rpm twice per revolution, even though input speed is perfectly constant.
4. If the application (e.g., a sensitive metering or synchronized drive) cannot tolerate this variation, a double universal joint with correct phasing or a dedicated CV joint should be specified instead of a single joint.

### Conclusion

Universal joints provide a simple, robust means of transmitting torque across an angular misalignment far beyond what flexible couplings accommodate, but introduce an inherent cyclic output velocity variation that grows with operating angle. Double universal joints, when correctly angle-matched and phased, cancel this variation, while dedicated constant velocity joints (Rzeppa, tripod) achieve true constant velocity by design across a wide angular range, at higher cost and complexity. Selection depends on required operating angle, sensitivity to velocity/torque ripple, installation precision achievable, and application-specific packaging constraints.

**Related Topics**

- Flexible Couplings: Elastomeric and Metallic
- Rigid Couplings
- Shaft Alignment Methods (Dial Indicator and Laser)
- Torsional Vibration Analysis in Drivetrains
- Driveshaft Design and Critical Speed
- Automotive Axle and Driveline Fundamentals