# cad-skill

A lightweight, progressive-disclosure **Agent Skill** for agentic CLI tools (**Antigravity CLI, Claude Code, Codex CLI, Gemini CLI, Cursor**) to plan, model, and verify 3D-printable and manufacturable CAD models and electronic enclosures using scriptable CAD (**CadQuery, FreeCAD, OpenSCAD**).

---

## Why `cad-skill`?

AI coding agents routinely generate CAD enclosures that look valid on screen but fail in real life:
- PCBs that cannot physically enter the shell past protruding USB-C or SMA connectors
- Side-wall ports mirrored onto the wrong face or blocked by thick walls and missing hex-nut wrench clearance
- Overhangs, unsupported bottom-facing counterbores, and thin floating perimeter strips that fail on an FDM printer
- Missing clearances (`0.0 mm` nominal fits), crushed SMD parts under wide standoffs, or pinched wires and LiPo batteries

`cad-skill` fixes these failure modes by enforcing a **4-gate engineering workflow**, **automated boolean collision assertions**, and a **mandatory Sequence of Installation (`ASSEMBLY.md`)**—without bloating your agent's context window.

---

## Context-Budget Architecture (Progressive Disclosure)

`cad-skill` is engineered to minimize token usage on every turn:

| Layer | Loaded When | Approx. Size | Contents |
| :--- | :--- | :---: | :--- |
| **1. Discovery** | Always (skill list) | ~50 tokens | YAML frontmatter (`name` + `description`) |
| **2. Core Router** | Skill activated | ~93 lines (~5.9 KB) | 4-gate workflow, FDM baseline invariants, conditional routing table |
| **3. On-Demand References** | Only if the design uses that feature | ~42–109 lines each | Focused domain sheets (SMA, USB-C, fasteners, sealing, CNC/IM, etc.) |

For example, a simple PLA enclosure with a USB-C board only loads `SKILL.md`, `fdm-dfm.md`, `pcb-mounting-and-fasteners.md`, and `connectors-usbc.md`—skipping SMA, sealing, DIN rail, and CNC sheets completely.

---

## Engineering Workflow (4 Gates)

```text
Gate 1: Intake & Source Inspection
  ├── Inspect PCB STEP/DXF/STL files (outline, thickness, holes, tall parts)
  ├── Lock an explicit coordinate datum (prevents mirrored cutouts)
  ├── Ask user for any undetectable dimensions (M2/M2.5/M3, head type, mounts)
  └── Complete Design Brief + Chronological Sequence of Installation
          │
          ▼
Gate 2: Conditional Reference Loading
  └── Load ONLY the references/*.md files required by the active design
          │
          ▼
Gate 3: Parametric Modeling
  ├── Top-of-script parameters (NOZZLE, XY_TOL, WALL, PCB_GAP, FOR_FDM)
  ├── External mounts & keep-outs modeled BEFORE internal standoffs
  └── Swept insertion volumes modeled for every internal component
          │
          ▼
Gate 4: Automated Verification & Deliverables
  ├── Assert swept insertion ∩ shell == 0 & screwdriver cylinders clear
  ├── Assert valid B-Rep solids & printer bed fit
  ├── Export per-part STEP + fine STL/3MF oriented on build plate (Z = 0)
  └── Export ASSEMBLY.md ([VERIFIED FROM STEP] or [ASSUMED] installation order)
```

---

## Repository Structure & Reference Catalog

```text
cad-skill/
├── SKILL.md                                   # Core agent workflow & conditional router
├── install.sh                                 # Installer for Linux & macOS (Bash)
├── install.ps1                                # Installer for Windows (PowerShell 5.1+/7+)
├── templates/
│   └── design-brief.md                        # Gate 1 datum, intake & installation sequence brief
├── references/
│   ├── planning-and-dfa.md                    # Assembly order, swept volumes, tolerance stackup, wiring
│   ├── fdm-dfm.md                             # Nozzle multiples, overhangs, lid joints, ribs, shrinkage
│   ├── pcb-mounting-and-fasteners.md          # Boss gaps, keep-outs, M2–M3, inserts, nut traps, LiPo
│   ├── connectors-sma.md                      # Edge-mount U-slot, bulkhead D-flat, torque & RF rules
│   ├── connectors-usbc.md                     # U-slot vs tilt-in, stadium cutout, mechanical backing
│   ├── ui-and-controls.md                     # Buttons, reset pinholes, LED light pipes, displays, labels
│   ├── sealing-and-cables.md                  # O-ring glands, strain relief, cable glands, barrel/RJ45
│   ├── mounting-interfaces.md                 # Keyholes, DIN rail, VESA, tripod insert, feet, pin hinges
│   ├── thermal-and-safety.md                  # Fans, thermal pads, convection, HV creepage & UL94-V0
│   ├── manufacturing-dfm.md                   # CNC milling, injection molding & sheet metal transition
│   └── cad-backend-patterns.md                # CadQuery / FreeCAD / OpenSCAD assertions & export hygiene
└── instructions.txt                           # Original PCB enclosure design notes
```

### What Each Reference Covers

| File | Key Rules & Specs Included |
| :--- | :--- |
| [planning-and-dfa.md](./references/planning-and-dfa.md) | Chronological `ASSEMBLY.md` (`[VERIFIED FROM STEP]` vs `[ASSUMED]`), top-down Z-stack vs split-shell vs `15°–30°` tilt-in, swept-volume collision checks, `15–25 mm` plug clearance, wire channels, pry slots, FR4 `±10%` tolerance stackup |
| [fdm-dfm.md](./references/fdm-dfm.md) | `0.4 mm` nozzle wall multiples (`1.6–2.4 mm`), `<= 45°` overhangs, `<= 10 mm` bridges, `45°` teardrops, `0.2 mm` sacrificial counterbore bridge membrane, `0.3 mm` XY tolerance, dog-bones, `0.4 mm` elephant's foot chamfer, stepped rabbet lid lips, snap-fits, stiffening ribs, PLA/PETG/ABS/ASA shrinkage |
| [pcb-mounting-and-fasteners.md](./references/pcb-mounting-and-fasteners.md) | `0.5 mm` hole-less boss gap + crush ribs, `2.5–3.5 mm` underside pin clearance, stepped standoff keep-out rings, `+8–10%` LiPo swelling margin, M2/M2.5/M3 SHCS & BHCS counterbores, heat-set inserts + sacrificial pockets, captive hex nut traps, `8–10 mm` driver keep-outs |
| [connectors-sma.md](./references/connectors-sma.md) | Edge-mount `6.7 mm` U-slot + locking lid tongue (`0.2 mm` radial / `0.25 mm` side gap) + square brass anti-torque pocket, bulkhead `6.35 mm` / `5.5 mm` D-flat, `12–14 mm` external wrench relief, `1.5–2.4 mm` wall thickness, `15–20 mm` coax bend sphere, `>= 5 mm` U.FL clearance, RF/grounding isolation |
| [connectors-usbc.md](./references/connectors-usbc.md) | Split-wall `9.0 mm` U-slot vs `20°` tilt-in, `9.0 × 3.2 mm` stadium cutout + `0.4 mm × 45°` chamfer, `1.2–1.6 mm` local wall thinning, `>= 1.2 mm` min strip, rear stop block (`0.1 mm` gap), lid crush rib |
| [ui-and-controls.md](./references/ui-and-controls.md) | Captive drop-in plungers vs flexure buttons, `1.5–2.0 mm` BOOT/RESET pinholes, `1.85 mm` holes for `1.75 mm` clear filament LED light pipes + baffles, display active-area windows & FPC relief, microSD finger scallops, debossed label minimums |
| [sealing-and-cables.md](./references/sealing-and-cables.md) | O-ring / silicone cord glands (`15–25%` compression, `R >= 3×CS` corners, `<= 40–50 mm` screw pitch), S-bend labyrinth strain relief, PG7/M12 cable glands, `5.5×2.1 mm` DC barrel jack, RJ45 latch clearance, screw terminal access |
| [mounting-interfaces.md](./references/mounting-interfaces.md) | Keyhole wall-mount slots (with rear PCB clearance), 35 mm EN 60715 DIN rail clip, VESA 75/100, `1/4"-20` tripod brass insert, `0.5–0.8 mm` rubber feet recesses, M3 / `1.75 mm` filament pin hinges |
| [thermal-and-safety.md](./references/thermal-and-safety.md) | 30/40/60/80 mm fan hole pitches, `>= 60–70%` open grill ratio, `>= 5 mm` plenum, `20–30%` silicone thermal pad compression, passive convection layout, HV (`> 48 V` / AC mains) creepage, finger-safe shrouds, UL94-V0 flag, EMI shielding |
| [manufacturing-dfm.md](./references/manufacturing-dfm.md) | `FOR_FDM` toggle separating prototype hacks from production CAD; 3-axis CNC internal corner radii & pocket depth limits; injection molding uniform walls, `1°–2°` draft & `50–60%` ribs; sheet metal bend radii, reliefs & hole-to-bend distances |
| [cad-backend-patterns.md](./references/cad-backend-patterns.md) | Ready-to-run CadQuery, FreeCAD Python, and OpenSCAD patterns for STEP bounding-box inspection, swept-volume boolean collision assertions, bed-volume checks, and fine STL tessellation (`0.05 mm` / `5°`) |

---

## Installation

Clone this repository, then run the installer for your OS and preferred agentic CLI(s).

### Linux & macOS ([install.sh](./install.sh))

Copies skill files directly into the target directory by default so sandboxed
CLI tools (such as Antigravity) can read `SKILL.md` across any workspace without
hitting symlink path-boundary blocks. Re-run after pulling updates:

```bash
# Check installation status across all supported agents
./install.sh --list

# Install (or update) globally for Antigravity CLI
./install.sh --antigravity

# Install for specific agents or all supported global agents
./install.sh --antigravity --claude --codex
./install.sh --all

# Install into a single project workspace (.agents/skills/cad-skill)
./install.sh --workspace /path/to/your-project

# Optional: symlink instead of copying, or uninstall
./install.sh --antigravity --symlink
./install.sh --uninstall --claude
```

### Windows PowerShell ([install.ps1](./install.ps1))

Copies skill files directly by default (use `-Symlink` for a directory junction):

```powershell
# Check installation status across all supported agents
.\install.ps1 -List

# Install (or update) globally for Antigravity CLI
.\install.ps1 -Antigravity

# Install for specific agents or all supported global agents
.\install.ps1 -Antigravity -Claude -Codex
.\install.ps1 -All

# Install into a single project workspace (.agents\skills\cad-skill)
.\install.ps1 -Workspace C:\path\to\your-project

# Optional: directory junction instead of copying, or uninstall
.\install.ps1 -Antigravity -Symlink
.\install.ps1 -Uninstall -Claude
```

### Supported Agent Install Paths

| Flag (`install.sh` / `install.ps1`) | Target Directory |
| :--- | :--- |
| `--antigravity` / `-Antigravity` | `~/.gemini/config/skills/cad-skill` |
| `--claude` / `-Claude` | `~/.claude/skills/cad-skill` |
| `--codex` / `-Codex` | `~/.codex/skills/cad-skill` |
| `--gemini` / `-Gemini` | `~/.gemini/skills/cad-skill` |
| `--agents` / `-Agents` | `~/.agents/skills/cad-skill` *(universal Agent Skills path)* |
| `--cursor` / `-Cursor` | `~/.cursor/skills/cad-skill` |
| `--workspace` / `-Workspace` | `<project>/.agents/skills/cad-skill` |

---

## Usage Examples

Once installed, start a new session in your agentic CLI and prompt naturally—the agent automatically activates `cad-skill` when designing enclosures or mechanical CAD:

- **With a PCB STEP file:**
  > *"Design a 3D-printable PETG enclosure for `board.step` using CadQuery. It has an edge-mount USB-C port, an edge-mount SMA antenna connector, and four M3 mounting holes for heat-set inserts. Include collision checks and `ASSEMBLY.md`."*
- **Without a STEP file (best-assumption mode):**
  > *"Create a DIN-rail mountable enclosure in FreeCAD for a 65×45 mm sensor board (no STEP file yet) with a microSD slot, two status LEDs, and a 40 mm fan. Tag all assumed dimensions in the installation sequence."*
- **Transitioning to production:**
  > *"Adapt this CadQuery enclosure script for 3-axis CNC aluminum milling using a `FOR_FDM = False` toggle."*

### Expected Deliverables from the Agent
1. Filled **Design Brief** (datum, detected/assumed dimensions, split strategy)
2. Parameterized CAD script with automated **swept-volume & tool-clearance assertions**
3. Separate per-part **STEP** + fine-tessellation **STL/3MF** files oriented on `Z = 0`
4. **FreeCAD project (`.FCStd`)** containing all named parts (or a ready-to-run `export_freecad.py` script if FreeCAD is not installed locally)
5. **`ASSEMBLY.md`** containing the chronological **Sequence of Installation** (`[VERIFIED FROM STEP]` or `[ASSUMED]`)

---

## Extending `cad-skill`

To add a new domain (e.g., gear trains, waterproof connectors, custom hardware standards) without inflating context usage:
1. Create a concise reference file in `references/<topic>.md` (~40–80 lines, tables + hard dimensions).
2. Add a single conditional trigger row to the Gate 2 table in [SKILL.md](./SKILL.md).
3. Re-run `./install.sh --antigravity` (or `.\install.ps1 -Antigravity`) to sync the updated files into your installed skill folder.

---

## Roadmap

- **Phase 1 (Complete):** Progressive-disclosure skill architecture, 4-gate CAD workflow with datum lock & `ASSEMBLY.md`, FDM DFM & DFA rules, lid joints, PCB mounting/fasteners/keep-outs, SMA & USB-C specs, UI/controls, sealing & cable glands, standard mounts & hinges, thermal/HV safety, CNC/injection-molding/sheet-metal DFM bridge, scriptable-CAD verification patterns, and cross-platform installers (`install.sh` + `install.ps1`).
- **Phase 2:** End-to-end reference example enclosures in `examples/` (CadQuery / FreeCAD) and tuning tolerances from real-world test prints and manufactured parts.
