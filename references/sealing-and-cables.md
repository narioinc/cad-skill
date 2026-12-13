# Sealing, Cable Strain Relief & Auxiliary Ports

Load this reference for dust/splash-resistant (IP-rated) enclosures, flying
cable exits, cable glands, DC barrel jacks, RJ45, or screw terminals.

## 1. O-Ring & Silicone Cord Sealing

- **Gland Sizing (Static Face Seal):** Target **`15–25%` compression** of the
  cord cross-section (`CS`) and **`<= 75–85%` gland fill** so the elastomer has
  room to deform without preventing lid closure:
  - For **`1.5 mm` CS cord:** groove **`1.9–2.0 mm` wide × `1.15–1.20 mm` deep**.
  - For **`2.0 mm` CS cord:** groove **`2.5–2.6 mm` wide × `1.55–1.60 mm` deep**.
- **Continuous Path & Corners:** Route the groove inside the screw bolt circle
  (never cross screw holes). Round all groove corners to **`R >= 3 × CS`** so
  the cord seats without kinking.
- **Screw Pitch:** Space perimeter fasteners **`<= 40–50 mm`** apart so the
  plastic lid does not bow upward between screws and break the seal.

## 2. Cable Exits & Strain Relief

- **Flying Leads (Labyrinth Strain Relief):** Never pass a loose wire straight
  through a plain hole. Add a 3-post **S-bend labyrinth channel** (gap =
  `cable_OD - 0.2 mm` or zip-tie anchor bridge) inside the exit so pulling the
  cable cannot stress PCB solder joints.
- **Panel-Mount Cable Glands (PG7 / M12):**
  - Provide a flat outer/inner boss (no fillets on seating faces) `2.0–3.0 mm`
    thick with a `45°` teardrop top if printed horizontally.
  - Reserve wrench clearance (`>= nut_across_corners + 4 mm`) around the outer
    boss and `>= 20 mm` internal clearance behind the locknut.

## 3. Common Auxiliary Power & Data Ports

- **DC Barrel Jack (5.5 × 2.1 mm):** Standard plug overmolds are **`10–12 mm` Ø**.
  If the jack is recessed inside a thick wall, counterbore the outer face to
  **`>= 13 mm` Ø** (leaving `<= 1.6 mm` wall around the jack nose) so the plug
  seats fully.
- **RJ45 / Ethernet:** Cut **`16.5 × 14.0 mm`** around a standard `16.0 × 13.5 mm`
  jack (use lid-split U-slot or bridge check) and leave **`>= 4 mm` clearance**
  above/below the latch tab so a finger can depress the release clip.
- **PCB Screw Terminals (Phoenix / Pluggable):** Align **`4.5–5.5 mm` Ø**
  vertical screwdriver access holes directly over every terminal screw, and
  reserve **`>= 15 mm`** clearance in front of the wire-entry side.
