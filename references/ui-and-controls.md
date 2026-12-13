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

## 2. Tactile Buttons & Reset Pinholes

- **Captive Drop-In Plungers (Preferred for Reliability):**
  - Model a separate button cap with an inner **anti-fallout flange** (`>= 1.0 mm`
    larger radially than the lid hole) so it drops in from inside before the PCB.
  - Apply **`0.3 mm` radial clearance** between plunger barrel and lid bore.
  - Leave **`0.2 mm` vertical air gap** between plunger bottom and tactile switch
    stem at rest so print tolerance never pre-presses the switch.
- **Compliant Flexure Buttons (Single-Piece Lid):**
  - Cut a U-shaped slot (`0.8–1.0 mm` wide) around the button face, leaving a
    living hinge beam `>= 10–12 mm` long and `0.8–1.2 mm` thick (`2–3` layers
    or perimeters) with a boss on the underside touching the switch (`0.2 mm` gap).
- **BOOT / RESET Pinholes:**
  - Use a **`1.5–2.0 mm` Ø** recessed funnel hole (`45°` outer countersink)
    aligned directly over the PCB switch so a paperclip/SIM tool cannot slip
    onto nearby components.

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
