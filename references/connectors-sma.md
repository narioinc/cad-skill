# SMA Connectors & RF Enclosure Rules

Load this reference when the design includes an edge-mount or bulkhead SMA
connector, U.FL/IPEX coax pigtail, or RF/antenna PCB. Always verify exact barrel
Z-center, protrusion, and square-body dimensions against the PCB STEP/CAD file
if available.

## 1. Choose Assembly Strategy by SMA Type

### A. Edge-Mount SMA (Soldered to PCB)
You cannot drop a PCB straight down (`-Z`) into a closed side hole. Use a
**lid-split U-slot** (preferred for FDM) or place the parting line through the
barrel Z-center:
1. **U-Slot Cutout:** Standard SMA thread (`1/4"-36`) is `6.35 mm` OD. Cut a
   vertical U-slot **`6.7 mm` wide** (`6.35 + 0.35 mm` FDM clearance) with a
   **`3.35 mm` radius** semicircular bottom cradle at the exact barrel Z-center.
2. **Locking Lid Tongue:** Extend a tab down from the lid with an inverted
   `3.35 mm` radius arc to capture the top of the threads. Leave **`0.2 mm`
   radial clearance** to the threads and **`0.25 mm` side gap** to the U-slot
   walls so the lid seats flush.
3. **PCB Edge Setback:** Position the PCB edge flush against the inner wall (or
   within **`0.5 mm`**) on the connector side so the threaded barrel protrudes
   fully.
4. **Anti-Rotation & Thrust Block:** Edge-mount SMAs have a square brass base
   (`~6.35 × 6.35 mm` or `7.0 × 7.0 mm`). Model an inner cradle pocket
   (`square_width + 0.3 mm`) hugging the flat brass sides to absorb tightening
   torque, plus a downward **lid crush rib** pressing onto bare PCB right behind
   the SMA body.

### B. Bulkhead SMA (Panel-Mount / U.FL Pigtail)
1. **D-Flat Anti-Rotation Hole:** Model a `6.35 mm` Ø hole with a `5.5 mm`
   D-flat (apply `XY_TOL = 0.3 mm` for FDM) so the bulkhead cannot spin when
   tightening the antenna.
2. **Boss Reinforcement:** Add gussets or thicken the wall locally around the
   bulkhead hole so nut torque does not crack Z layer lines.
3. **Coax Bend Radius (RG178 / RG316):** Reserve a **`15–20 mm` unobstructed
   keep-out sphere** behind the bulkhead SMA and directly above the U.FL jack.
4. **U.FL Z-Clearance:** Keep **`>= 5 mm`** vertical clearance above any U.FL
   plug so the lid or wires never pop it off.

## 2. Wall Thickness & External Wrench Clearance

- **Local Wall-Thinning Pocket:** If main walls are thick (`>= 2.4 mm`), cut a
  relief pocket on the outside face centered on the SMA barrel so wall thickness
  at the barrel is **`1.5 mm`** (pocketed) or **`2.0–2.4 mm`** (U-slot; hard max
  `< 2.5–3.0 mm`), ensuring at least **3–4 full threads** protrude outside.
- **Outer Clearance Diameter:** The external relief pocket / unobstructed zone
  must be **`12–14 mm` in diameter** (`11–12 mm` absolute minimum; **`16 mm` Ø**
  if using chunky hinged rubber-ducky antenna bases or thick RG58/LMR-240 coax
  boots) centered on the SMA barrel so an `8 mm` across-flats hex nut
  (`~9.2 mm` point-to-point), open-end wrench, or knurled antenna grip rotates
  freely without hitting walls, ribs, or lid overhangs. Reserve **`>= 25–35 mm`**
  straight external clearance behind thick coax strain-relief boots.

## 3. RF & Grounding Isolation

- **Trace Antenna Clearance:** Keep thick PLA/PETG walls **`>= 2–3 mm`** away
  from onboard PCB trace antennas; never run metal screws parallel to the SMA
  feedline.
- **Grounding Access:** If the SMA body must ground to a metal chassis or copper
  tape shield, keep the inner wall face around the hole completely flat (no
  fillets or recessed steps).
