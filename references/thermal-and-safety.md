# Active Cooling, Thermal Coupling & Electrical Safety

Load this reference for enclosures with cooling fans, heatsinks, thermal pads,
high heat dissipation, or high-voltage (`> 48 V` DC / AC mains) circuits.

## 1. Cooling Fan Mounts

| Fan Size | Mounting Hole Pitch (Square) | Center Cutout Ø | Screw Size |
| :--- | :---: | :---: | :---: |
| **30 mm** | `24.0 × 24.0 mm` | `28 mm` | `M3` |
| **40 mm** | `32.0 × 32.0 mm` | `38 mm` | `M3` |
| **60 mm** | `50.0 × 50.0 mm` | `57 mm` | `M4` |
| **80 mm** | `71.5 × 71.5 mm` | `77 mm` | `M4` |

- **Grill Open Area:** Keep intake/exhaust grilles **`>= 60–70%` open area**
  (hex or `45°` slot grid, `1.2–1.6 mm` ribs) to avoid choking airflow and
  causing blade-pass whine.
- **Plenum Clearance:** Reserve **`>= 5 mm`** unobstructed space directly in
  front of the intake and behind the exhaust hub.

## 2. Thermal Pads & Heatsink Coupling

- **Silicone Thermal Pad Compression:** When coupling an IC to a metal lid or
  heatsink block, size the nominal Z-gap for **`20–30%` compression** (e.g.,
  `1.5 mm` pad → `1.1 mm` gap; `2.0 mm` pad → `1.5 mm` gap).
- **Stackup Safety:** Never exceed `40%` compression at worst-case PCB thickness
  (`+0.16 mm`), or excessive force will bow the PCB and crack BGA/QFN joints.
- **Passive Convection:** Place cool air intake slots near the **bottom** and
  warm exhaust slots near the **top** of opposite walls; orient vents downward
  or shielded if splash resistance is required.

## 3. High-Voltage (`> 48 V` DC / AC Mains) & EMI Basics

- **Creepage & Clearance:** Keep all external metal fasteners, mounting inserts,
  and user-accessible openings outside required HV creepage/clearance distances
  (`>= 6–8 mm` air/surface distance for 230 V AC mains; add internal insulating
  barrier ribs between HV and low-voltage sections).
- **Finger-Safe Terminals:** Recess AC mains terminal blocks and fuse holders
  behind a shrouded cover or tool-only lid (no snap-fit access to live mains).
- **Flame-Retardant Material:** Flag **UL94-V0** rated filament/resin (e.g.,
  FR-ABS, FR-PETG, PC-FR) in the Design Brief and verification summary.
- **EMI / RF Shielding:** If using copper tape or snap-on EMI cans, keep inner
  seating surfaces flat and leave `>= 1.0 mm` clearance around shield cans.
