# USB-C Port & Cutout Rules (FDM)

Load this reference when the PCB has an edge-mount USB-C receptacle (flush or
protruding). Verify exact receptacle height and protrusion from the PCB STEP
file if available.

## 1. Solve the Protrusion Insertion Trap (DFA)

When the metal USB-C shell protrudes `1.5–2.5 mm` past the PCB edge, the board
cannot drop straight down (`-Z`) into a closed side wall:
- **Split-Wall U-Slot (Preferred for FDM):** Place the lid parting line along
  the top edge (or centerline) of the USB-C port. Cut an open-top **`14.0 mm`
  wide U-slot** (chunky-cable default; or merged width for close-pitch dual
  ports; `9.0 mm` only if tight bezel requested on a proud protruding shell) in
  the lower shell so the PCB drops straight down (`-Z`). Close the top of the
  slot with a downward **lid tongue** (`0.25 mm` side gap) — this also
  eliminates bridge droop.
- **Angled Tilt-In (Only if a Solid Wall Is Mandatory):** Reserve **`>= 15 mm`**
  unobstructed floor space behind the PCB and limit rear standoff heights so the
  board can tilt `20°`, insert the USB-C nose into the cutout, and pivot flat.

## 2. Default Chunky-Cable Cutout & Dual-Port Merging

Most dev boards (ESP32, TP4056, Raspberry Pi, etc.) have flush or slightly
recessed USB-C sockets where a tight bare-shell cutout (`9.0 × 3.2 mm`) blocks
thick braided/PD cable overmolds (`12–14 mm × 7–8.5 mm`):

- **Default Single USB-C Cutout (Chunky-Cable Ready):** Cut a **`14.0 × 7.6–9.0 mm`**
  stadium/rounded-rectangle opening (`R = 3.0–3.8 mm` ends) with a **`45°` outer
  chamfered flare** (expanding to `~16.4 × 10.0 mm` at the outer wall face) so
  thick braided and PD plugs seat completely without hitting the wall.
- **Close-Pitch Dual USB-C (e.g., ESP32-S3 Dev Boards):** When two USB-C ports
  sit closer than `overmold_width + 2.0 mm` (e.g., `~11.9 mm` center-to-center),
  **merge them into one unified stadium opening** (`pitch + 13.5–14.0 mm` wide ×
  `7.6–9.0 mm` tall, e.g., `25.4 × 7.6 mm`) with a **`45°` outer chamfered
  flare**. Never leave a fragile `< 2.0 mm` plastic sliver between ports.
- **Continuous 360° Split-Port Flare (Lid + Base):** Whenever the lid (or a
  downward lid tongue) forms the top edge of a flared U-slot or split port,
  **subtract the exact same full 360° `45°`-flared cutout solid from BOTH
  `LowerShell` and `Lid`** so the lid's mating edge carries the matching `45°`
  outer flare—never leave a sharp `90°` corner on the lid side of the port.
  *(When the lid prints flipped `180°` face-down, that `45°` flare slopes upward
  from the build plate and stays 100% support-free.)*
- **Tight Shell-Hugging Cutout (Opt-In Only):** Only use a tight **`9.0 × 3.2 mm`**
  (`1.6 mm` end radii) cutout with `0.4 mm × 45°` outer chamfer when the metal
  USB-C tongue protrudes proud of the outer wall **and** the user explicitly
  wants a tight bezel fit.
- **External Keep-Out Zone:** Keep lid overhangs, ribs, mounting ears, and screw
  bosses outside a **`15.0 × 10.0 mm`** clear zone centered on the port, with
  **`>= 25–30 mm`** straight external exit clearance for stiff cable strain
  reliefs.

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
