# USB-C Port & Cutout Rules (FDM)

Load this reference when the PCB has an edge-mount USB-C receptacle (flush or
protruding). Verify exact receptacle height and protrusion from the PCB STEP
file if available.

## 1. Solve the Protrusion Insertion Trap (DFA)

When the metal USB-C shell protrudes `1.5–2.5 mm` past the PCB edge, the board
cannot drop straight down (`-Z`) into a closed side wall:
- **Split-Wall U-Slot (Preferred for FDM):** Place the lid parting line along
  the top edge (or centerline) of the USB-C port. Cut an open-top **`9.0 mm`
  wide U-slot** in the lower shell so the PCB drops straight down (`-Z`). Close
  the top of the slot with a downward **lid tongue** (`0.25 mm` side gap) —
  this also eliminates bridge droop.
- **Angled Tilt-In (Only if a Solid Wall Is Mandatory):** Reserve **`>= 15 mm`**
  unobstructed floor space behind the PCB and limit rear standoff heights so the
  board can tilt `20°`, insert the USB-C nose into the cutout, and pivot flat.

## 2. Exact FDM Cutout Geometry

- **Pill / Stadium Cutout:** **`9.0 mm × 3.2 mm`** (`1.6 mm` end radii) around
  a standard `8.4 mm × 2.6 mm` metal USB-C shell (`0.3 mm` per-side clearance
  for seam blobs and first-layer bulge).
- **Outer Entry Chamfer:** Add a **`0.4 mm × 45°` chamfer** around the outer
  cutout edge so bulky USB-C cable overmolds seat cleanly without catching.

## 3. Wall Thickness & Structural Backing

- **Local Wall Thinning:** If main walls are `2.4 mm` or `3.2 mm`, locally thin
  the *inside* face around the port to **`1.2 mm` or `1.6 mm`** (exact `0.4 mm`
  nozzle multiples) so the metal shell sits flush or `0.2 mm` proud of the outer
  face.
- **No Thin Floating Strips:** Keep any remaining plastic strip above or below
  the cutout **`>= 1.2 mm`** (3 perimeters) thick so it does not delaminate when
  unplugging stiff cables.
- **Rear PCB Stop Block:** Add a solid vertical block or rib immediately behind
  the USB-C housing (**`0.1 mm` gap**) so plug insertion force transfers into
  the shell rather than shearing PCB screws or solder pads.
- **Top Clamp Rib (Crush Rib):** Add a downward rib on the lid underside
  pressing onto the bare PCB directly behind the USB-C receptacle to resist
  upward/downward cable levering.
