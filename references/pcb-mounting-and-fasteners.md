# PCB Mounting & Fastener Mechanics

Load this reference when mounting PCBs, designing standoffs, or specifying
screws, counterbores, and heat-set inserts.

## 1. PCB Mounting, Keep-Outs & Component Clearances

Inspect the PCB STEP/CAD file first to detect mounting holes and tall/bottom parts:
- **No mounting holes (Full 6-DOF Snug Cradle — No Glue, No Floating):** Never
  leave a hole-less PCB floating on two loose rails. Constrain it on **all 3
  axes**:
  - `-Z`: stepped bottom ledges with an open center for underside solder pins.
  - `±X / ±Y`: perimeter retaining walls or bosses (`0.15–0.3 mm` snug fit or
    `0.5 mm` gap) plus a thrust backstop behind any edge-mount port.
  - `+Z`: downward lid hold-down clamp ribs (crush ribs) landing **only** on
    verified pad-free / component-free areas.
- **With mounting holes:** Provide proper standoffs and hardware for **M2, M2.5,
  or M3** **Allen Socket Head (SHCS)** or **Allen Button Head (BHCS)** screws
  with **flat counterbores**. **Never default to conical countersunk screws**
  unless the user explicitly requests them.
- **Unknown dimensions:** If hole diameter, thread size, or preferred head style
  cannot be detected from the source files, **ask the user** before modeling.
- **Underside Solder-Pin / SMD Clearance:** Reserve **`>= 2.5–3.5 mm`** vertical
  clearance below the PCB bottom face for through-hole pins and bottom-side SMDs
  unless the STEP confirms a flat single-sided board.
- **Stepped Standoff Keep-Out Rings:** Never let a wide `7–8 mm` heat-set boss
  crush adjacent SMD components or traces; step the top `1.0–1.5 mm` of the
  standoff down to match the PCB mounting-hole keep-out ring diameter.
- **LiPo Battery Swelling Margin:** Reserve **`+8–10%` Z-thickness margin**
  (and smooth, puncture-free walls with no sharp ribs or screw tips) for pouch
  LiPo batteries; retain with perimeter walls and compressible foam, never hard
  rigid clamps.

## 2. Fastener Dimension Table (FDM 0.4 mm Nozzle Defaults)

| Size | Lid Clearance Hole | Heat-Set Insert Hole (Ø × Depth) | Sacrificial Bottom Pocket | Self-Tapping Pilot Ø | Min Boss Outer Ø (Insert) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **M2** | `2.2 mm` | `3.2 mm × 4.0 mm` | `+1.0 mm` depth | `1.7 mm` | `6.4 mm` |
| **M2.5** | `2.7 mm` | `3.6 mm × 4.5 mm` | `+1.0 mm` depth | `2.2 mm` | `7.2 mm` |
| **M3** | `3.2 mm` | `4.0 mm × 5.0 mm` | `+1.5 mm` depth | `2.6 mm` | `8.0 mm` |

> Adjust insert hole Ø to the user's specific brass insert datasheet if provided.

### Allen Head Counterbore Dimensions (Includes FDM Clearance)

| Size | Socket Head (SHCS) Ø × Depth | Button Head (BHCS) Ø × Depth |
| :--- | :---: | :---: |
| **M2** | `4.4 mm × 2.4 mm` | `4.2 mm × 1.5 mm` |
| **M2.5** | `5.2 mm × 2.9 mm` | `5.2 mm × 1.8 mm` |
| **M3** | `6.2 mm × 3.4 mm` | `6.4 mm × 2.1 mm` |

### Captive Hex Nut Traps (Fallback When Inserts Are Unavailable)

| Size | Nut Across-Flats (AF) + Tol | Trap Slot Width | Trap Thickness (H + Tol) |
| :--- | :---: | :---: | :---: |
| **M2** | `4.0 + 0.3 mm` | `4.3 mm` | `1.9 mm` |
| **M2.5** | `5.0 + 0.3 mm` | `5.3 mm` | `2.3 mm` |
| **M3** | `5.5 + 0.3 mm` | `5.8 mm` | `2.7 mm` |

- Use side-entry drop-in slots or bottom hex pockets (with a `0.2 mm`
  sacrificial bridge layer if the pocket faces the build plate).

## 3. Mandatory Fastener Rules

1. **Through-Hole vs. Threaded:** Always use an oversized clearance hole in the
   lid/top shell (`2.2` / `2.7` / `3.2 mm`) so the screw pulls the two halves
   together instead of binding in the top piece.
2. **Sacrificial Insert Pocket:** Extend heat-set insert holes `1.0–1.5 mm`
   deeper than the insert length (at screw clearance Ø) so melted plastic has
   somewhere to flow without seizing the screw.
3. **Flush Heads:** Add counterbores (preferred for SHCS/BHCS) or chamfers so
   screw heads sit flush and do not snag on external surfaces.
4. **Standoff Strength:** Add **`1.5 mm` fillets** or radial gussets at the base
   of every vertical screw boss and PCB standoff to prevent layer-line shear.
5. **Driver Access Keep-Out:** Maintain an unobstructed **`8–10 mm` diameter**
   cylinder extending straight out above every screw head for hex-key / driver
   clearance.
6. **Pad-Free Lid Clamps / Crush Ribs:** Never place lid hold-down pillars,
   crush ribs, or standoffs on top of **solder pads, wire-termination pads
   (e.g., power/battery pads), headers, or SMD components**. Verify every clamp
   contact footprint against the PCB STEP/layout so it lands only on bare
   pad-free PCB margins (`>= 1.0 mm` clear of pads/SMDs) or stops `0.2 mm` above
   a rigid metal connector shield.
7. **Top-Down Clamping Near High-Load Ports:** Never rely solely on PCB screws
   to resist cable/antenna torque; pair with pad-free lid crush ribs and rear
   stop blocks.
