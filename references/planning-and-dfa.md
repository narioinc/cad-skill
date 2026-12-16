# Planning & Design for Assembly (DFA)

Load this reference when laying out enclosures, multi-part assemblies, wire
routing, or serviceable housings.

## 0. Component-Driven Recursive Discovery Matrix

During Gate 1, audit every component in the BOM/STEP files and ask concise,
grouped follow-up questions until no blocking ambiguity remains (skip items
already answered by the prompt or STEP files):

| Component / Subsystem | Questions to Audit | Recursive Follow-Up Branches |
| :--- | :--- | :--- |
| **Wireless MCU / RF** *(ESP32, LoRa, BLE, Wi-Fi)* | Onboard PCB/ceramic antenna or external antenna? | External → SMA bulkhead vs. edge-mount, wall face, coax pigtail clearance. Onboard → RF keep-out wall & no parallel screws. |
| **Enclosure Closure** | Screwed lid or snap-on lid? | Screwed → M2/M2.5/M3, SHCS vs. BHCS, heat-set inserts vs. captive hex nuts vs. self-tapping. Snap-on → pry slot location & service frequency. |
| **Battery & Power** | Battery powered? Exact cell size? | Battery → chemistry & L×W×T (e.g., LiPo +10% swell, 18650), stacked vs. side-by-side placement, removable door vs. internal, charger port & power switch. |
| **Board Controls, Switches & I/O** | Which ports, switches (slide/tactile/DIP/toggle/rotary), LEDs, displays, or GPIO headers need access? | Ports → chunky-cable clearance & wall face. **Switches** → present 3D interaction options (slide → captive slider rocker cap vs. finger scallop; tactile → flexure vs. captive plunger vs. pinhole; toggle → guard shroud; DIP → access window vs. cover; rotary → printed knob). LEDs → light pipes vs. sight holes. |
| **Mounting & Environment** | Handheld, desk, wall, DIN rail, or outdoor? | Desk → rubber feet. Wall/DIN/VESA → mount face & load direction. Heat/Outdoor → vents/fan vs. O-ring seal & PETG/ASA material. |

Stop asking and proceed to Gate 3 only when every active subsystem above is
resolved (or the user explicitly approves best-assumption defaults).

## 1. Chronological Sequence of Installation (Mandatory Plan & Deliverable)

Never treat component placement as simultaneous. Define a numbered **Sequence
of Installation** in the design brief before writing CAD geometry, and export
it as **`ASSEMBLY.md`** alongside the final CAD files:
1. **Include every part in order:** heat-set inserts/nut traps, captive buttons
   & light pipes, PCBs, batteries, internal cables/coax pigtails, gaskets/O-rings,
   lid, fasteners, and external hardware (SMA hex nuts, cable glands, rubber feet).
2. **Specify per step:** target part, **insertion vector** (e.g., `-Z` drop-in
   or `20°` tilt-in along `+X`), required fastener/tool, and any retention/torque
   check.
3. **Tag basis explicitly:**
   - **STEP files provided:** Derive exact geometry/vectors from the STEP models
     and tag steps `[VERIFIED FROM STEP]`.
   - **No STEP files provided:** Generate a **Best-Assumption Sequence of
     Installation** and tag every assumed dimension or feature explicitly
     (e.g., `[ASSUMED: 1.6 mm PCB, M3×8 SHCS, 2.0 mm USB-C protrusion]`) so the
     user can verify assumptions before printing or fabricating.
4. Verify each step is physically possible with all earlier parts installed.

## 2. Component Placement & Split Strategies

Group components by how they enter the shell:

| Strategy | When to Use | Rule |
| :--- | :--- | :--- |
| **Top-Down Z-Stack** | Boards, batteries, and modules without side protrusions (or with U-slots) | All parts drop straight down along `-Z` with zero horizontal undercuts. |
| **Split-Shell / Clamshell** | Side-protruding ports, switches, or barrels | Place the parting line through the Z-center (or top edge) of the cutouts. Never require flexing enclosure walls to snap a board in. |
| **Angled Tilt-In** | Solid side wall is mandatory with a protruding port | Reserve `>= 15 mm` unobstructed floor space behind the PCB and limit rear standoff height so the board can tilt `15°–30°`, engage the port cutout, and pivot flat. |

## 3. Swept-Volume Keep-Outs & Collision Assertions

Model insertion envelopes—not just resting component shapes:
- **Linear Drop-In:** Extrude each internal part's 2D footprint all the way up
  through the open top of the shell. Assert boolean intersection with all walls,
  ribs, and screw bosses equals `0`.
- **Angled Insertion:** Model both the resting solid and a tilted entry solid
  (rotated `15°–30°` along the entry vector). Assert zero boolean intersection
  with surrounding geometry.
- **Tool Clearance:** Reserve a cylindrical keep-out zone (`8–10 mm` diameter)
  extending straight out of the enclosure above every screw boss so a driver
  shaft can reach the fastener.
- **Actual Reference Solid Interference Check:** Whenever source STEP/STL models
  are provided for PCBs, switches, connectors, or batteries, place them at their
  exact mounted poses and assert `shell ∩ component_solid == 0` and
  `lid ∩ component_solid == 0` (catches flange, pin, and boss collisions that
  simplified box estimates miss).
- **Iterative Edit Cleanup:** When changing a component's mounting strategy
  (e.g., switching from a cradle to panel-mount flange screws), delete all
  superseded pillars/retaining features and leave the mating face flat and clear
  around the full flange and fastener nuts.
- **No Hairline Parallel Gaps (Wall Unification):** Never place two parallel
  internal walls or retaining lips `< 2.0 mm` apart (hairline slits fuse messily
  in FDM). Unify them into **one shared wall** whose opposite faces retain both
  adjacent compartments cleanly.
- **Port & Inter-Board Cable Passage Keep-Outs (Anti-Blocking Rule):** Model a
  continuous keep-out solid for every external port tunnel and every internal
  wall cutout / inter-board wiring passage (extending from the source board
  compartment, through the divider wall, into the destination compartment).
  **Always union all support beams, ledges, ribs, and standoffs first, then
  subtract all port and cable-passage keep-outs LAST**, and assert zero boolean
  intersection against the final lower shell and lid so a support beam can
  never block a cable cutout.

## 4. Wire Routing, Plugs & Chunky Cable Clearances

- **Internal Plug Clearance:** Reserve `15–25 mm` unobstructed keep-out directly
  in front of every JST, Dupont, or USB internal header so plugs can mate/unmate.
- **External Chunky-Cable Overmold Keep-Outs:** Model an external overmold
  keep-out box/cylinder for every side-wall port (see
  [sealing-and-cables.md](./sealing-and-cables.md)) and assert zero collision
  against lid lips, mounting ears, ribs, and adjacent plugs.
- **Wire Channels:** Include explicit routing troughs or cable tie-down loops so
  wires cannot be pinched by the lid rim or crush ribs.
- **Bend Radius:** Avoid sharp `90°` bends near solder joints; provide smooth
  routing paths with gradual radii (and `25–40 mm` straight exit outside stiff
  external cables).

## 5. Serviceability, External Mounts & Keep-Outs

Design external interfaces **before** internal standoffs:
- **External Mounting:** Place mounting ears, zip-tie slots, or recessed bolt
  holes first so structural mounts never collide with internal PCB bosses.
- **Pry Slots:** For snap-fit lids, add a `1–2 mm` fingernail or flathead
  screwdriver notch along the seam for non-destructive opening.
- **Sensor & Antenna Isolation:** Keep structural ribs, metal fasteners, and
  thick plastic walls clear of optical lenses, LiDAR fields of view, and onboard
  PCB trace antennas (`>= 2–3 mm` away from trace antennas).

## 6. Tolerance Stackup & Datum Chain

Do not calculate clearances in isolation—account for cumulative stackup
(`floor → standoff → PCB → connector → lid`):
- **FR4 PCB Variance:** Standard `1.6 mm` PCBs vary by **`±10%` (`±0.16 mm`)**,
  and soldered connector heights vary by `±0.2 mm`.
- **Anchor to PCB Datum:** Dimension all side-wall port cutouts and lid crush
  ribs relative to the **PCB datum**, not the enclosure floor.
- **Compliance Margin:** Leave `0.2–0.3 mm` compliance (or compressible foam)
  on clamping features so a `1.75 mm` PCB never prevents the lid from seating.
