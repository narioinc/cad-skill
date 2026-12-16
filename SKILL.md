---
name: cad-skill
description: >-
  Plan, design, and verify 3D-printable and manufacturable CAD models and
  electronic enclosures using scriptable CAD (CadQuery, FreeCAD, OpenSCAD).
  Use when creating enclosures from PCB STEP/CAD files, designing mechanical
  parts for FDM 3D printing, planning assembly sequences, or checking DFA/DFM
  clearances, fasteners, and connector cutouts.
---

# CAD Engineering & Enclosure Design Skill

Follow this workflow whenever planning or generating CAD models. Do **not**
jump straight into geometry code—complete the planning gate first, and load
only the reference files relevant to the current design to conserve context.

## Workflow Gates

### Gate 1: Intake, Component Audit & Recursive Clarification
1. **Inspect existing CAD/STEP files first.** If PCB/component STEP/DXF/STL
   files exist, extract exact board outlines, thicknesses, mounting hole
   coordinates/diameters, flange footprints, and tall/protruding component
   envelopes before assuming any dimension. For SMD targets (LEDs, buttons,
   sensors), verify package geometry/pin count/designators—never guess by
   approximate bounding-box size alone.
2. **Audit every component for implicit cutouts & enclosure features.** Before
   modeling, scan each board/part for features the user may not have explicitly
   mentioned:
   - **Wireless / RF boards (ESP32, LoRa, BLE, Wi-Fi):** Onboard PCB/ceramic
     antenna (keep-out & thin wall) vs. external antenna (SMA bulkhead or
     edge-mount cutout + coax bend clearance)?
   - **Dev boards / MCUs & switches:** Which USB/programming ports, **switches**
     (slide/SPDT, tactile buttons, DIP, toggle, rotary), status LEDs, displays,
     SD slots, or GPIO headers need external access? For every external switch,
     **offer concrete 3D-printable actuation options** (e.g., captive slider
     rocker cap vs. finger scallop for slide switches; flexure vs. captive
     plunger vs. pinhole for tactile buttons; protective shroud for toggles).
   - **Closure & fasteners:** Screwed lid (M2/M2.5/M3? SHCS or BHCS? heat-set
     inserts, captive hex nuts, or self-tapping?) vs. snap-on lid (with pry
     slot)?
   - **Battery & power:** Battery chemistry & exact sizing (e.g., LiPo L×W×T,
     18650, AA), preferred bay placement (stacked under PCB vs. side-by-side),
     charging port cutout, and power switch?
   - **Mounting & environment:** Handheld/desk (rubber feet), wall/DIN/VESA
     mount, indoor vs. vented/sealed, target print material (PLA/PETG/ASA)?
3. **Ask recursive clarifying questions until ready.** Ask concise, grouped
   questions for every unresolved item above (skip anything already specified in
   the prompt, README, or STEP files). If an answer opens a new branch (e.g.,
   "external antenna" → bulkhead vs. edge-mount & wall face; "screws" → size &
   insert type), ask a focused follow-up round. **Do not start Gate 3 modeling
   until all blocking ambiguities are clarified** (unless the user explicitly
   says to proceed with best assumptions).
4. **Lock an explicit coordinate datum** (e.g., PCB bottom face at `Z = PCB_Z`,
   origin at PCB center or bottom-left, `+X/+Y` port locations verified against
   the STEP bounding box) to prevent mirrored cutouts.
5. **Fill a compact Design Brief** (see [design-brief.md](./templates/design-brief.md)):
   - Target manufacturing process (default: FDM 3D printing, 0.4 mm nozzle)
   - Split strategy (Top-Down Z-Stack vs. Split-Shell / Clamshell)
   - Chronological **Sequence of Installation** (step 1 → step N, with insertion
     vectors for every part — **STEP-verified** when CAD files exist, or
     **best-assumption** with explicit `[ASSUMED]` tags when no STEP is provided)
   - External mounts, serviceability needs, and thermal/RF keep-outs

### Gate 2: Load Only Relevant References
Read **only** the reference sheets that apply to the active design:

| Condition / Feature in Design | Load Reference |
| :--- | :--- |
| Multi-part assembly, enclosure layout, wires, ports, serviceability | [planning-and-dfa.md](./references/planning-and-dfa.md) |
| FDM 3D printing (overhangs, walls, tolerances, strength, thermals) | [fdm-dfm.md](./references/fdm-dfm.md) |
| PCB mounting, standoffs, M2/M2.5/M3 screws, heat-set inserts | [pcb-mounting-and-fasteners.md](./references/pcb-mounting-and-fasteners.md) |
| SMA antenna connector (edge-mount or bulkhead) / RF PCB | [connectors-sma.md](./references/connectors-sma.md) |
| USB-C port (flush or protruding edge-mount) | [connectors-usbc.md](./references/connectors-usbc.md) |
| Buttons, slide/toggle/DIP/rotary switches, LEDs, light pipes, displays, microSD, labels | [ui-and-controls.md](./references/ui-and-controls.md) |
| O-ring sealing, cable glands, strain relief, chunky cable overmolds (HDMI/USB-A/barrel/RJ45/audio) | [sealing-and-cables.md](./references/sealing-and-cables.md) |
| Keyhole mounts, DIN rail, VESA, tripod insert, rubber feet, pin hinges | [mounting-interfaces.md](./references/mounting-interfaces.md) |
| Fans, heatsinks, thermal pads, convection vents, or HV (>48V / AC mains) | [thermal-and-safety.md](./references/thermal-and-safety.md) |
| Production manufacturing (CNC, injection molding, sheet metal) | [manufacturing-dfm.md](./references/manufacturing-dfm.md) |
| Implementing STEP inspection & collision assertions in code | [cad-backend-patterns.md](./references/cad-backend-patterns.md) |

### Gate 3: Parametric Modeling
1. **Parameterize all critical dimensions at the top of the script:**
   `NOZZLE = 0.4`, `XY_TOL = 0.3`, `WALL = 2.0` (or `1.6`/`2.4`), `PCB_GAP = 0.5`,
   plus detected board/component coordinates.
2. **Model external constraints before internal layout** (mounting ears, bolt
   holes, sensor/antenna keep-outs) so internal standoffs never collide with them.
3. **Model swept insertion & passage keep-out volumes** for every internal part,
   port tunnel, and inter-board cable/wire cutout.
4. **Enforce boolean order (cutouts LAST):** Union all structural geometry
   (walls, standoffs, support beams, ledges, ribs, bosses) **before**
   subtracting port openings and internal cable-passage keep-outs—so no support
   beam or rib can ever block a cutout.

### Gate 4: Automated Verification & Export
Before declaring a model ready:
1. **Run automated checks in script** (see [cad-backend-patterns.md](./references/cad-backend-patterns.md)):
   - **Mating enclosure parts** (`LowerShell ∩ Lid == 0`, and every pair of
     printed parts in assembled pose) — catches alignment-lip vs. corner-boss
     and divider-wall collisions
   - **Placed reference solids** (every provided PCB, switch, battery STEP/STL)
     ∩ final shell/lid volume `== 0` (catches flange/boss/pillar crashes)
   - Swept insertion path ∩ enclosure body volume `== 0`
   - All **port tunnels & inter-board wire/cable passage keep-outs** ∩ final
     shell/lid volume `== 0` (verifies no support beam, standoff, or rib blocks
     any cutout or wiring tunnel)
   - Tool clearance cylinders above every screw boss unobstructed
   - **B-Rep validity AND exported STL mesh verification** (`isValid()` +
     `isClosed()` on solids, and `not hasNonManifolds()` +
     `not hasSelfIntersections()` on exported STLs)
   - Connector wall thickness & external wrench/plug clearance verified against PCB STEP
2. **Export deliverables:**
   - Separate per-part **STEP** + fine-tessellation **STL/3MF** (`<= 0.05 mm`
     linear, `<= 5°` angular), each oriented with its build-plate face on `Z = 0`
     and checked against the target printer bed volume.
   - **FreeCAD project output (`.FCStd`):** Always produce a `.FCStd` file in
     **assembled pose** containing all named enclosure parts **plus every
     provided input STEP/STL file** (PCBs, switches, connectors, batteries)
     embedded at its exact mounted position inside a `Reference_Components`
     group so fit and finish can be inspected directly in FreeCAD (natively from
     FreeCAD, or via `freecad.cmd` / `freecadcmd` — see
     [cad-backend-patterns.md](./references/cad-backend-patterns.md)). If
     FreeCAD is not installed, output a ready-to-run `export_freecad.py` /
     `.FCMacro` script and note it in the summary.
   - **`ASSEMBLY.md`** documenting the full **Sequence of Installation** for all
     parts (marking each step `[VERIFIED FROM STEP]` or `[ASSUMED]`).
   - Keep the output folder clean (delete temporary `_inspect*` scratch scripts).
3. **Report a concise verification summary:** key dimensions, clearances used,
   print orientation, sequence of installation (highlighting any `[ASSUMED]`
   items if STEP files were not provided), and open questions.

---

## Mandatory Baseline Invariants (FDM Default)

Always enforce these unless the user specifies another process or nozzle:

- **Wall thickness:** Exact multiples of `0.4 mm` nozzle (min `1.6 mm` structural;
  min `1.2 mm` local thinned pocket/strip).
- **Global XY clearance:** `XY_TOL = 0.3 mm` per side (`0.2–0.4 mm` range) on
  slots, lid lips, cutouts, and nut traps.
- **No-support geometry:** No overhangs steeper than `45°`; no flat bridges
  `> 10 mm` (`15 mm` absolute max). Use `45°` teardrops on horizontal holes and
  lid-split U-slots for wide side ports.
- **Bed adhesion & strength:** `0.4 mm × 45°` bottom chamfer (elephant's foot
  relief) on bed-facing outer edges; `1.5 mm` fillets/gussets at vertical boss bases.
- **Fasteners & PCB fit:** Default to **Allen Socket Head (SHCS) or Button Head
  (BHCS) flat counterbores**—never conical countersunk screws unless explicitly
  requested. Hole-less boards must be constrained on **all 3 axes (6-DOF)**
  (bottom ledges + perimeter walls + thrust backstop + pad-free lid clamp ribs),
  never left floating on rails; never place lid clamps over solder/wire pads.
- **No hairline wall gaps:** Unify adjacent parallel internal walls or retaining
  lips separated by `< 2.0 mm` into one shared structural wall.
- **Chunky-cable port cutouts (default):** Always size USB/data/charging cutouts
  for **chunky cable overmolds** (e.g., `14.0 × 7.6–9.0 mm` with a `45°` outer
  flare for USB-C), NOT bare metal shell dimensions—unless the user explicitly
  requests a tight flush fit on a proud protruding shell. Merge close-pitch dual
  ports (e.g., ESP32-S3 dual USB-C) into one unified stadium opening whenever
  the plastic bridge between overmolds would be `< 2.0 mm`. When a port is split
  at the lid parting line (U-slot closed by the lid), **subtract the same full
  360° flared cutout solid from BOTH `LowerShell` and `Lid`** so the `45°` outer
  flare continues seamlessly onto the lid's mating edge (never leave a sharp
  `90°` lid corner above a flared port).
- **Unobstructed cutouts & cable passages:** Subtract all port openings and
  inter-board cable/wire pass-throughs **after** unioning all support beams,
  standoffs, and ribs, and assert zero intersection with their keep-out volumes.
- **Chronological assembly:** Every part must have a collision-free insertion
  vector (drop-in `-Z` or verified `15°–30°` tilt-in). Never require flexing
  plastic walls to force a board past protruding ports.
- **FreeCAD `.FCStd` fit-and-finish assembly:** Always export a multi-part
  `.FCStd` FreeCAD project file in **assembled pose** containing all enclosure
  parts **and every provided input STEP/STL component** placed in a
  `Reference_Components` group, regardless of authoring CAD backend.
