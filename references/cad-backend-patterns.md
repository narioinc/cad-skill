# Scriptable CAD Verification Patterns

Load this reference when writing or verifying CAD scripts (CadQuery, FreeCAD
Python, or OpenSCAD). Every enclosure script must include automated collision
and clearance assertions before exporting STEP/STL.

## 1. Mandatory Script Structure

```text
1. Parameters block (NOZZLE, XY_TOL, WALL, board & fastener dims)
2. Source STEP/DXF import & bounding-box/hole extraction (if available)
3. Keep-out & swept-insertion volume definitions
4. Enclosure lower shell + lid geometry
5. Automated DFA/DFM assertions (fail fast on any collision)
6. Export STEP + build-plate-oriented STL/3MF
```

## 2. CadQuery Patterns (Recommended for CLI Agents)

### Inspect PCB STEP Bounding Box
```python
import cadquery as cq

pcb = cq.importers.importStep("board.step")
bb = pcb.val().BoundingBox()
print(f"PCB size: {bb.xlen:.2f} x {bb.ylen:.2f} x {bb.zlen:.2f} mm")
print(f"Bounds X:[{bb.xmin:.2f},{bb.xmax:.2f}] Y:[{bb.ymin:.2f},{bb.ymax:.2f}] Z:[{bb.zmin:.2f},{bb.zmax:.2f}]")
```

### Assert Zero Collision on Swept Insertion & Tool Clearance
```python
def assert_no_interference(solid_a: cq.Workplane, solid_b: cq.Workplane, label: str, tol: float = 1e-3):
    inter = solid_a.intersect(solid_b)
    vol = sum(s.Volume() for s in inter.solids().vals())
    assert vol <= tol, f"DFA COLLISION [{label}]: intersection volume = {vol:.3f} mm^3"

# Example: linear -Z drop-in swept volume for a rectangular PCB footprint
pcb_swept = (
    cq.Workplane("XY")
    .workplane(offset=PCB_Z)
    .rect(PCB_W + 2 * XY_TOL, PCB_L + 2 * XY_TOL)
    .extrude(ENCLOSURE_H + 20.0)
)
assert_no_interference(lower_shell, pcb_swept, "PCB -Z drop-in")

# Example: 10 mm screwdriver shaft clearance above a screw boss at (bx, by, bz)
driver_keepout = (
    cq.Workplane("XY")
    .workplane(offset=bz)
    .center(bx, by)
    .circle(5.0)  # 10 mm diameter
    .extrude(50.0)
)
assert_no_interference(lid, driver_keepout, "Screwdriver access")
```

### Validate Solid Integrity, Bed Fit & Fine Export
```python
BED_X, BED_Y, BED_Z = 220.0, 220.0, 220.0  # Adjust to target printer

for name, part in [("lower_shell", lower_shell), ("lid", lid)]:
    solid = part.val()
    assert solid.isValid(), f"Invalid B-Rep geometry in {name}"
    bb = solid.BoundingBox()
    assert bb.xlen <= BED_X and bb.ylen <= BED_Y and bb.zlen <= BED_Z, (
        f"{name} exceeds print bed: {bb.xlen:.1f}x{bb.ylen:.1f}x{bb.zlen:.1f} mm"
    )
    # Export each part separately, pre-oriented on Z=0, with fine STL tessellation
    cq.exporters.export(part, f"out/{name}.step")
    cq.exporters.export(part, f"out/{name}.stl", tolerance=0.05, angularTolerance=0.087)
```

## 3. FreeCAD Python Patterns & Mandatory `.FCStd` Output

Always deliver a `.FCStd` FreeCAD document containing all named enclosure parts
(even when modeling in CadQuery or OpenSCAD).

### Native FreeCAD Collision Check & `.FCStd` Export
```python
import FreeCAD, Part

# Check boolean interference between two Part.Shape objects
common = lower_shell_shape.common(swept_volume_shape)
assert common.Volume <= 1e-3, f"DFA COLLISION: {common.Volume:.3f} mm^3"

# Inspect imported STEP
pcb_shape = Part.read("board.step")
bb = pcb_shape.BoundBox
print(f"PCB: {bb.XLength:.2f} x {bb.YLength:.2f} x {bb.ZLength:.2f} mm")

# Save named multi-part .FCStd project
doc = FreeCAD.newDocument("Enclosure")
for name, shape in [("LowerShell", lower_shell_shape), ("Lid", lid_shape)]:
    obj = doc.addObject("Part::Feature", name)
    obj.Shape = shape
doc.recompute()
doc.saveAs("out/enclosure.FCStd")
```

### Convert Exported STEP Parts to `.FCStd` (From CadQuery / OpenSCAD)
Run with `freecadcmd export_freecad.py` (or deliver `export_freecad.py` if
FreeCAD is not installed locally):
```python
import glob, os, FreeCAD, Part

doc = FreeCAD.newDocument("Enclosure")
for step_path in sorted(glob.glob("out/*.step")):
    name = os.path.splitext(os.path.basename(step_path))[0]
    obj = doc.addObject("Part::Feature", name)
    obj.Shape = Part.read(step_path)
doc.recompute()
doc.saveAs("out/enclosure.FCStd")
```

## 4. OpenSCAD Patterns

OpenSCAD lacks native Python assertions on volume, so expose a debug mode flag
and verify with an external check (e.g., `openscad -o collision.stl -D check_collisions=true model.scad`
and verify the resulting mesh has zero triangles / empty geometry):

```openscad
check_collisions = false;

module collision_check() {
    intersection() {
        lower_shell();
        pcb_swept_volume();
    }
}

if (check_collisions) {
    collision_check();
} else {
    lower_shell();
}
```
