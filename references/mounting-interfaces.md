# Standard Mounting Interfaces & Pin Hinges

Load this reference when adding wall mounts, DIN rail clips, VESA/tripod
mounts, rubber feet recesses, or hinged inspection doors.

## 1. Keyhole Wall-Mount Slots

- **Typical `#6` / `M4` Pan-Head Screw:**
  - Large entry bore: **`8.5–9.0 mm` Ø**
  - Vertical shank slot: **`4.5 mm` wide × `8–10 mm` long** (rounded top)
  - Rear head pocket: **`>= 3.5 mm` deep** behind a `1.6–2.0 mm` front web.
- **PCB Collision Check:** Always enclose the rear keyhole pocket with an
  internal wall or verify `>= 2 mm` clearance between the protruding screw head
  and the PCB underside / solder pins.

## 2. DIN Rail Clip (35 mm Top-Hat, EN 60715)

- **Rail Profile:** `35.0 mm` outer width (`35.4 mm` printed clearance),
  `1.0 mm` flange lip thickness (`1.4 mm` slot height), `7.5 mm` rail depth.
- **Clip Geometry:** Fixed upper hook (`>= 2.4 mm` thick) + flexible lower
  spring latch (`1.6–2.0 mm` beam, `>= 15 mm` long) with a flathead screwdriver
  release slot (`5 × 2 mm`).
- **Print Orientation:** Print the clip on its **side** (extrusion perimeters
  running along the hook and spring arm) so snap-on force never shears Z layers;
  mount to the enclosure with M3 screws if the main shell prints flat.

## 3. VESA & Tripod Mounts

| Standard | Pattern / Thread | FDM Boss Spec |
| :--- | :--- | :--- |
| **VESA 75** | `75.0 × 75.0 mm` square (`4× M4`) | `M4` heat-set inserts (`5.6 mm` Ø × `6.0 mm` deep) or `4.4 mm` through-holes |
| **VESA 100** | `100.0 × 100.0 mm` square (`4× M4`) | Same as VESA 75; reinforce flat panel with diagonal stiffening ribs |
| **Tripod (`1/4"-20`)** | Single `1/4"-20 UNC` female thread | `8.0 mm` Ø × `8.0 mm` deep hole for `1/4"-20` brass insert; boss OD `>= 15 mm` + gussets |

## 4. Rubber Feet Recesses

- Recess circular pockets **`0.5–0.8 mm` deep** (`foot_OD + 0.5 mm` Ø, e.g.,
  `10.5 mm` Ø for `10 mm` stick-on silicone bumpers) on the bottom face so
  adhesive feet cannot shear off sideways during sliding.

## 5. Pin Hinges (Inspection Doors & Clamshells)

- **Pin Options:** `M3` socket screw (`3.3 mm` bore) or **`1.75 mm` filament**
  (`2.05 mm` bore, ends mushroomed with a warm tool).
- **Knuckle Clearances:** Alternate odd/even knuckles (e.g., 3 on base, 2 on
  lid) with **`0.3 mm` axial gap** between knuckles and **`0.3 mm` radial
  clearance** between moving knuckle OD and mating housing cutout.
- **Stop Angle:** Model a flat chamfered stop face at `90°–110°` open angle so
  the lid cannot over-rotate and snap the hinge knuckles.
