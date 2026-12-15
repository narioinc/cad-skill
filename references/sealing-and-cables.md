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

## 3. Chunky Cable Overmolds & Auxiliary Port Clearances

Never size recessed cutouts or port spacing to the bare metal connector shell
alone—always model the **chunky cable overmold envelope** so thick braided or
molded plugs seat fully and adjacent cables do not collide:

| Connector | Nominal Shell Cutout | Chunky Overmold Relief Pocket | Notes |
| :--- | :---: | :---: | :--- |
| **USB-C** | `9.0 × 3.2 mm` | **`14.0 × 9.0 mm`** (`R=3 mm`) | Needed whenever metal lip is recessed |
| **USB-A** | `13.2 × 5.8 mm` | **`18.0 × 11.0 mm`** | Allow `>= 30 mm` external cable exit |
| **Micro-USB** | `8.0 × 3.2 mm` | **`13.0 × 8.5 mm`** | Common thick power-bank/charger boots |
| **HDMI (Full)** | `15.0 × 5.5 mm` | **`22.0 × 13.0 mm`** | Heavy shielded cables need `>= 40 mm` bend exit |
| **Micro-HDMI** | `7.2 × 3.4 mm` | **`13.0 × 8.5 mm`** | Fragile port—never let boot hit wall |
| **DC Barrel (5.5×2.1)** | `9.0 mm` Ø | **`13.5–14.0 mm` Ø** | Leave `<= 1.6 mm` inner wall so plug seats |
| **3.5 mm TRS Audio** | `6.5 mm` Ø | **`11.0–12.0 mm` Ø** | Accommodates chunky molded/metal plugs |
| **RJ45 / Ethernet** | `16.5 × 14.0 mm` | **`20.0 × 18.0 mm`** | Keep `>= 4–5 mm` finger space for snagless latch |

- **Continuous Flare Across Parting Lines:** Whenever a flared port opening is
  split across the `LowerShell`/`Lid` parting line (e.g., U-slot closed by the
  lid or lid tongue), subtract the **same full 360° flared cutout solid** from
  **both** halves so the lid's mating edge has a matching `45°` flare instead of
  a sharp `90°` snagging corner.
- **Close-Pitch / Adjacent-Port Merging:** Keep **`>= 2.0 mm`** solid wall
  between neighboring **overmold relief envelopes** (not just metal shells).
  When two adjacent ports are closer than `overmold_width + 2.0 mm` (e.g., dual
  USB-C on an ESP32-S3), **merge them into a single unified stadium opening**
  with a `45°` outer chamfered flare rather than leaving a fragile thin sliver.
  Keep mounting ears, screw bosses, and lid lips outside every overmold envelope.
- **External Cable Bend Clearance:** Reserve **`>= 25–40 mm`** straight
  unobstructed exit space outside external ports (more for stiff HDMI/coax/AC
  cords) before any wall, mounting bracket, or DIN rail obstruction.
- **PCB Screw Terminals (Phoenix / Pluggable):** Align **`4.5–5.5 mm` Ø**
  vertical screwdriver access holes directly over every terminal screw, and
  reserve **`>= 15 mm`** clearance in front of the wire-entry side.
