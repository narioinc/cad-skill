# Design for Manufacturing — FDM 3D Printing (DFM)

Load this reference for all FDM 3D-printed enclosures and mechanical parts.
Default baseline assumes a **0.4 mm nozzle**. Adjust multiples proportionally if
the user specifies another nozzle diameter.

## 1. Wall Thickness & Nozzle Multiples

- Set all vertical wall thicknesses to exact multiples of the nozzle diameter
  (`0.4 mm`) to eliminate weak gap-fill voids:
  - **Minimum structural wall:** `1.6 mm` (4 perimeters)
  - **Typical rigid enclosure wall:** `2.0 mm` or `2.4 mm` (5–6 perimeters)
  - **Local thinned pocket / minimum strip:** `1.2 mm` (3 perimeters) — never
    leave floating strips thinner than `1.2 mm` above/below port cutouts.

## 2. Print Orientation, Overhangs & Bridges

- **Declare the build-plate face upfront** and orient the exported part with
  that face on `Z = 0`.
- **Overhangs:** Ban overhangs steeper than `45°` to avoid internal supports.
- **Bridges:** Never generate flat horizontal bridges `> 10 mm` (`15 mm` hard max).
- **Horizontal Holes:** Convert side-wall circular holes (SMA, screws, LEDs) to
  **45° teardrops** at the top crest so they print cleanly without droop.
- **Bottom-Facing Counterbores (Sacrificial Bridge):** When a screw counterbore
  faces the build plate (`Z = 0`), insert a **`0.2 mm` (1-layer) sacrificial
  membrane** across the transition to the smaller through-hole so the slicer
  bridges flat instead of printing a floating ring in mid-air; punch through
  with a screw or drill post-print.
- **Wide Side Ports:** Split wide ports (e.g., USB-C) at the lid parting line as
  open-top **U-slots** closed by a downward lid tongue instead of bridging.

## 3. Clearances & Corner Reliefs

| Feature | Recommended Value | Notes |
| :--- | :--- | :--- |
| Global XY clearance (`XY_TOL`) | `0.3 mm` per side (`0.2–0.4 mm`) | Apply to PCB slots, lid lips, snap-fits, nut traps, and port cutouts. |
| Dog-bone corner reliefs | `0.5–1.0 mm` radius cutouts | Add at sharp internal `90°` corners so square PCBs sit flat despite printed corner rounding. |
| Lid tongue side gap | `0.25 mm` per side | Prevents lid-to-slot binding. |
| Bed-facing outer edges | `0.4 mm × 45°` chamfer | Elephant's foot relief for clean first-layer fit and flush seams. |

## 4. Layer-Line Strength

Vertical posts, snap-fit clips, and tall bosses are weakest along Z layer lines:
- Add **`1.5 mm` fillets** (or gussets) at the base of every vertical screw boss
  and PCB standoff.
- Reinforce bulkhead or high-torque walls locally with gussets or thickened
  bosses so tightening nuts does not split layer lines.
- Orient snap-fit cantilevers so bending stress runs along extruded perimeters,
  not across Z layer seams.
- **Large Panel Stiffness:** For flat walls/lids spanning `> 70–80 mm`, add
  internal stiffening ribs (`0.8–1.2 mm` wide, `2–3` perimeters) to prevent
  bowing or oil-canning.
- **External Edge Breaking:** Chamfer or fillet all external edges (`0.6–1.5 mm`)
  to remove sharp `90°` corners and reduce impact stress concentrations.

## 5. Lid-to-Base Alignment Joints & Snap-Fits

Avoid flat butt-joints that slide sideways or rattle:
- **Stepped Rabbet / Alignment Lip:** Model a mating lip `0.8–1.2 mm` thick
  (2–3 perimeters) and `1.5–2.5 mm` tall with **`0.25–0.3 mm` radial clearance**
  and **`0.3–0.5 mm` Z-clearance** at the lip tip so the outer rim seats flush.
  **Always notch/relieve the alignment lip around corner screw bosses, internal
  divider walls, and U-slot ports**, and verify `LowerShell ∩ Lid == 0`.
- **Corner Registration Pins:** When walls are too thin for a full lip, add
  2–4 asymmetric `2.5–3.0 mm` chamfered pins/sockets to prevent reversed lids.
- **Cantilever Snap-Fits:** Keep beam length `>= 5×` beam thickness, undercut
  `0.6–1.0 mm` with a `30°–45°` lead-in ramp, and orient the cantilever so
  deflection bends along continuous perimeters (not across Z layer lines).

## 6. Material Shrinkage, Warping & Thermals

| Material | Shrinkage | Design Compensation |
| :--- | :---: | :--- |
| **PLA** | `~0.2%` | Standard `XY_TOL = 0.3 mm`; low Tg (`~55–60 °C`) — avoid near hot regulators. |
| **PETG** | `0.3–0.5%` | Good general enclosure default; slightly stringier on bridges. |
| **ABS / ASA** | `0.6–0.8%` | Add `>= 3.0 mm` outer vertical corner radii (or mouse ears) to resist bed warping. |

- **Vertical Hole Undersizing:** Small Z-axis holes typically print `0.15–0.3 mm`
  undersized in FDM; add `+0.2 mm` to nominal clearance holes.
- **Thermal & Airflow:** For enclosures housing power regulators, compute
  modules, or batteries, add support-free ventilation slots (`<= 45°` louvers or
  vertical slots) and thermal air gaps; recommend PETG/ABS/ASA in the summary.
