# Production Manufacturing DFM (CNC, Injection Molding, Sheet Metal)

Load this reference when designing parts intended for—or transitioning from FDM
prototyping to—CNC milling, injection molding, or sheet metal fabrication.

## 1. Separating FDM Prototype Hacks from Production CAD

When a project will transition from 3D printing to production, guard FDM-only
features behind a boolean parameter (`FOR_FDM = True/False`) so the core model
stays clean:
- **FDM-only (disable for production):** `45°` teardrop holes, `0.2 mm`
  sacrificial counterbore membranes, crush ribs, heat-set insert bosses, and
  elephant's foot chamfers.
- **Keep for both:** Datum coordinate system, swept-volume DFA checks, connector
  clearances, PCB keep-outs, and tool access cylinders.

## 2. CNC Milling (3-Axis Aluminum / Delrin / Acetal)

- **Internal Vertical Corners:** Endmills are round—never leave sharp `90°`
  internal vertical corners. Set internal corner radii **`>= (pocket_depth / 6)`**
  and **`>= tool_radius + 0.5 mm`** (e.g., `R >= 2.0–3.2 mm` for standard
  `3–6 mm` endmills) to avoid chatter and expensive micro-tooling.
- **Pocket Depth:** Keep pocket depth **`<= 4×` endmill diameter** (`<= 6×` max).
- **Minimum Wall Thickness:** `>= 0.8 mm` (metals), `>= 1.5 mm` (plastics).
- **No Hidden Undercuts:** Keep all features accessible along `±Z` (or minimal
  setups); use tapped holes (`depth <= 3× Ø`) instead of heat-set inserts.
- **Floor Fillets:** Avoid non-standard internal floor radii unless needed; use
  sharp floor corners (flat endmill) or standard ball-nose radii.

## 3. Injection Molding (ABS / PC / Nylon)

- **Uniform Nominal Wall Thickness:** Target **`1.5–2.5 mm`** uniform walls
  across the entire shell. Core out thick bosses/blocks to prevent sink marks
  and warping.
- **Draft Angles:** Apply **`1°–2°` draft** on all faces parallel to the mold
  pull direction (`+1°` per `0.025 mm` of surface texture depth).
- **Ribs & Bosses:** Keep rib thickness **`<= 50–60%`** of nominal wall
  thickness (e.g., `1.0–1.2 mm` rib on a `2.0 mm` wall) and height `<= 3×` wall;
  add `0.5×` wall base fillets.
- **No Undercuts:** Eliminate side holes/snap undercuts where possible, or place
  ports directly on the mold parting line to avoid costly side-action sliders.

## 4. Sheet Metal (Laser Cut + Press Brake)

- **Uniform Gauge:** Single constant material thickness `T` (e.g., `1.0–2.0 mm`
  aluminum or steel).
- **Bend Radius & Reliefs:** Set inside bend radius **`R >= T`** (aluminum `5052`
  or steel; `>= 1.5×T` for `6061`). Add bend relief notches (`width >= T`,
  `depth >= T + R`) wherever a bend terminates mid-edge.
- **Hole-to-Bend Distance:** Keep holes/slots **`>= 2×T + R`** away from any
  bend line so holes do not distort during forming.
- **Min Flange Length:** Keep bent flanges **`>= 4×T`** so the press brake die
  can grip them.
