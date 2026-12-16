# User Interfaces, Controls & Markings

Load this reference when the enclosure includes tactile buttons, reset pinholes,
status LEDs, displays, SD/microSD slots, or embossed/debossed labels.

## 1. Verifying SMD Feature Coordinates in STEP Files

Never place a button, LED, or sensor cutout solely by matching an approximate
`W × L` bounding box (e.g., mistaking a `3 × 3 mm` QFN IC for an SMD LED):
- Inspect sub-shape geometry, pin count/layout, package height, lens vs. IC
  body, and silkscreen/reference designators in the STEP assembly.
- If multiple similarly sized SMD packages exist on the board, list the
  candidate coordinates/features or ask the user to confirm before cutting the
  lid.

## 2. Switches & External Actuation Mechanisms

Whenever the PCB or BOM contains switches, **ask the user which switches need
external operation** and present these concrete 3D-printable interaction options
before modeling:

### A. Slide Switches (PCB-Mounted or Panel-Mount SPDT / SPST)
- **Option 1 — Captive 3D-Printed Slider Rocker / Thumb Cap (Default when recessed or short stem):**
  - Export a separate printable **slider rocker cap** (`slider_cap.step/.stl`,
    included in `.FCStd` and `ASSEMBLY.md`) that drops in from inside before the
    PCB/switch is seated.
  - **Geometry:** Inner anti-fallout flange (`>= 1.5 mm` wider than the wall
    slot on all sides), internal pocket hugging the switch actuator nub
    (`stem_W + 0.25 mm`, `stem_T + 0.25 mm`), and a ribbed/serrated external
    thumb rocker (`0.3 mm` clearance in the guide slot).
  - **Slot Travel Length:** `rocker_neck_len + switch_throw + 0.6 mm` so the
    switch reaches both mechanical end-stops cleanly without binding.
- **Option 2 — Direct Finger-Access Scallop:** Only when the switch handle
  protrudes `>= 2.0 mm` past the outer wall; add a `10–14 mm` wide chamfered
  finger scallop around the slot.

### B. Tactile Push Buttons (Top-Facing or Right-Angle Side-Facing)
- **Option 1 — Captive Drop-In Plungers (Preferred for Reliability / Side Buttons):**
  - Model a separate button cap (`button_cap.step/.stl`) with an inner
    **anti-fallout flange** (`>= 1.0 mm` larger radially than the bore) so it
    drops in from inside before the PCB.
  - Apply **`0.3 mm` radial clearance** between plunger barrel and bore, and
    leave **`0.2 mm` air gap** to the tactile switch stem at rest so print
    tolerance never pre-presses the switch.
- **Option 2 — Compliant Flexure Buttons (Single-Piece Lid):**
  - Cut a U-shaped slot (`0.8–1.0 mm` wide) around the button face, leaving a
    living hinge beam `>= 10–12 mm` long and `0.8–1.2 mm` thick (`2–3` layers
    or perimeters) with an underside nub `0.2 mm` above the switch stem.
- **Option 3 — Recessed BOOT / RESET Pinholes:**
  - Use a **`1.5–2.0 mm` Ø** recessed funnel hole (`45°` outer countersink)
    aligned directly over the PCB switch so a paperclip/SIM tool cannot slip
    onto nearby components.

### C. Toggle, Rocker, DIP & Rotary Switches
- **Toggle / Panel Rocker Switches:** Match wall thickness to the snap-clip grip
  range (`1.6–2.4 mm`) or add a D-flat/keyway for threaded toggle bushings.
  Offer an optional **protective guard shroud** (`2–4 mm` raised flanking ribs)
  to prevent accidental bumps in pockets/bags.
- **DIP Switches:** Offer a **recessed `45°`-beveled tool window** or a
  **snap-in/hinged service cover** to prevent accidental flips.
- **Rotary Encoders / Potentiometers:** Bore shaft hole (`shaft_OD + 0.4 mm`)
  and offer a **3D-printed press-fit D-shaft/knurled knob** (`+0.2 mm` bore fit,
  `>= 0.5 mm` Z-gap between knob skirt and enclosure face), or a recessed
  thumbwheel window for edge pots.

## 3. Status LEDs & Light Pipes

- **1.75 mm Filament Light Pipe (Best FDM Method):**
  - Model a **`1.85–1.95 mm` Ø** through-hole directly above each SMD LED;
    press-fit a short piece of transparent PETG/PC `1.75 mm` filament flush with
    the outer surface.
- **Open Light Tunnels & Baffles:**
  - If using open holes (`2.0–3.0 mm` Ø), extend a thin collar (`0.8 mm` wall)
    down to within `0.5 mm` of the PCB around each LED so adjacent status LEDs
    do not bleed light into each other.

## 4. Displays (OLED / LCD) & microSD Slots

- **Display Windows:** Size the outer window to the **active display area +
  `0.5 mm` per side** (hiding the raw glass bezel/FPC), bevel the inner edge at
  `45°` for wider viewing angles, and cut a dedicated relief pocket for the
  fragile FPC ribbon cable (never pinch an FPC under a lid rib).
- **SD / microSD Card Slots:** Cut a **`13.0 × 2.4 mm`** slot (for microSD)
  plus a **`12–16 mm` wide × `3–4 mm` deep finger/nail scallop** on the outer
  wall so the card can actually be gripped and ejected.

## 5. Embossed & Debossed Labels (0.4 mm Nozzle)

| Face Orientation | Recommended Style | Depth / Height | Min Stroke Width |
| :--- | :--- | :---: | :---: |
| **Top / Bottom (Z-flat)** | Debossed (recessed) preferred | `0.4–0.6 mm` | `>= 0.8 mm` (bold sans-serif) |
| **Vertical Side Wall** | Shallow deboss only | `<= 0.4 mm` | `>= 0.8 mm` (avoids overhangs) |

- Avoid embossed text on the build-plate face (`Z = 0`); use `0.4 mm` debossed
  text instead so the enclosure sits flat on the print bed.
