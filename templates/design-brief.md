# CAD Design Brief (Gate 1 Template)

Fill this brief before writing any CAD geometry code. Keep it concise.

## 1. Project, Component Audit & Manufacturing Target
- **Project:** `<name>`
- **CAD Backend:** `<CadQuery | FreeCAD | OpenSCAD>`
- **Process / Material:** `FDM 3D Print | 0.4 mm nozzle | <PLA / PETG / ASA>`
- **Source Files:** `<PCB .step / .dxf / manual dimensions>`
- **Clarified Decisions (Recursive Gate 1 Q&A):**
  - **RF / Antenna:** `<onboard antenna keep-out | external SMA bulkhead / edge-mount on face ...>`
  - **Closure & Fasteners:** `<M2/M2.5/M3 SHCS/BHCS + heat-set inserts / hex nuts / self-tapping | snap-on lid + pry slot>`
  - **Battery & Power:** `<none | cell type & exact L×W×T, placement (stacked vs side-by-side), charger port, power switch>`
  - **User Access / Controls:** `<ports, BOOT/RST buttons, status LEDs, display, SD slot, engraving>`
  - **Mounting & Environment:** `<desk/feet | wall keyhole | DIN | VESA | vented / sealed>`
- **Remaining Open Questions / Assumptions:** `<none, or list explicit user-approved assumptions>`

## 2. Datum & Key Detected Dimensions
- **Coordinate Datum:** `<e.g., Origin = PCB center, PCB bottom face = Z=3.5 mm, +X = USB-C edge, -X = SMA edge>`
- **PCB Outline (W × L × T) & Underside Clearance:** `<mm; min 2.5–3.5 mm underside for solder pins/SMDs>`
- **Mounting Holes & Keep-Outs:** `<coordinates, Ø, & silkscreen keep-out Ø, or "None -> 0.5 mm boss gap + crush ribs">`
- **Fasteners:** `<M2 / M2.5 / M3 | SHCS / BHCS | heat-set insert / self-tapping>`
- **External Ports / Connectors:**
  - `<e.g., Edge-mount USB-C on +X, protrusion 2.0 mm, Z-center 4.5 mm>`
  - `<e.g., Edge-mount SMA on -X, 6.35 mm thread, 7.0 mm square base>`
- **Internal Cables, Battery & Keep-Outs:** `<JST headers (15–25 mm plug clearance), U.FL coax (15–20 mm sphere), LiPo (+8–10% swelling Z-margin), antennas, sensors>`

## 3. Enclosure Split & Print Orientation
- **Split Strategy:** `<Top-Down Z-Stack | Split-Shell / Clamshell | U-slot + Lid Tongue>`
- **Parting Line Z:** `<mm>`
- **Lower Shell Build Face:** `<bottom face on Z=0>`
- **Lid Build Face:** `<top outer face flipped onto Z=0>`
- **External Mounts / Serviceability:** `<mounting ears, pry slots, vent slots>`

## 4. Chronological Sequence of Installation
- **Basis:** `<VERIFIED FROM STEP | BEST-ASSUMPTION (no STEP provided)>`
1. `<e.g., [VERIFIED] Press-fit 4× M3 brass heat-set inserts into lower shell bosses (-Z, soldering iron)>`
2. `<e.g., [ASSUMED: 1.75 mm filament] Insert LED light pipes and captive button plungers into lid (-Z)>`
3. `<e.g., [VERIFIED] Drop PCB straight down (-Z) so USB-C and SMA barrels seat into U-slots>`
4. `<e.g., [ASSUMED: 20 mm JST clearance] Route battery JST wire through +Y channel and plug into header>`
5. `<e.g., [VERIFIED] Seat lid straight down (-Z), engaging alignment lip, U-slot tongues, and PCB crush ribs>`
6. `<e.g., [VERIFIED] Tighten 4× M3×8 SHCS through lid clearance holes (-Z, 2.5 mm hex key)>`
7. `<e.g., [VERIFIED] Thread external SMA lock washer and 8 mm hex nut onto protruding barrel (+X, 8 mm wrench)>`

## 5. Planned Automated Assertions & Deliverables
- [ ] Mating parts (`LowerShell ∩ Lid == 0`) and placed reference solids unobstructed
- [ ] PCB swept insertion volume ∩ lower shell `== 0`
- [ ] Port tunnels, inter-board cable passages, plug/cable & antenna keep-outs clear
- [ ] Screwdriver clearance cylinders (`8–10 mm` Ø) above all screw bosses clear
- [ ] Solid validity + STL manifold check before exporting per-part STEP, STL/3MF, **FreeCAD `.FCStd`** (with `Reference_Components`), and **`ASSEMBLY.md`**
