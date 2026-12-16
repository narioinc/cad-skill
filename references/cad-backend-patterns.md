# Scriptable CAD Verification Patterns

Load this reference when writing or verifying CAD scripts (CadQuery, FreeCAD
Python, or OpenSCAD). Every enclosure script must include automated collision
and clearance assertions before exporting STEP/STL.

## 1. Mandatory Script Structure

```text
1. Parameters block (NOZZLE, XY_TOL, WALL, board & fastener dims)
2. Source STEP/DXF import & bounding-box/hole extraction (if available)
3. Keep-out solids: swept insertion, port tunnels, inter-board cable passages, tool cylinders
4. Structural geometry: union walls, floor, standoffs, support beams, ledges, ribs
5. Subtract ALL port cutouts (using shared 360° flared solids on BOTH LowerShell & Lid for split ports) & cable-passage keep-outs LAST (prevents supports blocking cutouts)
6. Automated DFA/DFM assertions (fail fast on any collision or blocked passage)
7. Export per-part STEP + fine STL/3MF (Z=0) + FreeCAD .FCStd + ASSEMBLY.md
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

# Example: inter-board cable passage & port tunnel keep-out (must be clear of all supports/ribs)
cable_passage_keepout = (
    cq.Workplane("YZ")
    .workplane(offset=DIVIDER_X - 10.0)
    .center(PASSAGE_Y, PASSAGE_Z)
    .rect(PASSAGE_W, PASSAGE_H)
    .extrude(20.0)  # Spans fully through divider wall + both board compartments
)
# Always subtract keep-outs AFTER unioning support beams/standoffs, then assert:
assert_no_interference(lower_shell, cable_passage_keepout, "Inter-board cable passage")
assert_no_interference(lid, cable_passage_keepout, "Lid vs cable passage")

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

### Native FreeCAD Collision Check, STL Verification & `.FCStd` Export
> **FreeCAD CLI (`freecad.cmd`) Pitfalls:**
> - `freecad.cmd script.py` sets `__name__ == "<module>"` (NOT `"__main__"`) — do not guard execution with `if __name__ == "__main__":`.
> - `freecad.cmd` swallows uncaught exceptions and exits `0` — always wrap `main()` in `try: ... except Exception: traceback.print_exc(); sys.exit(1)`.
> - Snap-packaged FreeCAD isolates `/tmp`; keep scripts inside the workspace directory.

```python
import sys, traceback, FreeCAD, Part, Mesh, MeshPart

try:
    # 1. Mating shell-to-lid check (catches alignment lip vs corner boss / divider crashes)
    sl_inter = lower_shell_shape.common(lid_shape)
    assert sl_inter.Volume <= 1e-2, f"SHELL-VS-LID COLLISION: {sl_inter.Volume:.3f} mm^3"

    # 2. Check boolean interference between enclosure and EVERY placed reference component
    for comp_name, comp_shape in placed_reference_components.items():
        for shell_name, shell_shape in [("Base", lower_shell_shape), ("Lid", lid_shape)]:
            inter = shell_shape.common(comp_shape)
            assert inter.Volume <= 1e-2, (
                f"COMPONENT COLLISION [{shell_name} vs {comp_name}]: {inter.Volume:.3f} mm^3"
            )

    # 3. Export fine STL & verify clean manifold mesh (B-Rep isValid != clean STL)
    for name, shape in [("lower_shell", lower_print_shape), ("lid", lid_print_shape)]:
        clean = shape.removeSplitter()
        mesh = MeshPart.meshFromShape(Shape=clean, LinearDeflection=0.05, AngularDeflection=0.087, Relative=False)
        if mesh.hasNonManifolds() or mesh.hasSelfIntersections() or not mesh.isSolid():
            mesh.fixIndices()
            mesh.fixDegenerations()
            mesh.removeDuplicatedPoints()
            mesh.removeDuplicatedFacets()
            mesh.removeNonManifolds()
            mesh.harmonizeNormals()
            mesh.fillupHoles(100)
            mesh.harmonizeNormals()
        assert not mesh.hasNonManifolds() and not mesh.hasSelfIntersections(), f"BAD STL MESH: {name}"
        mesh.write(f"out/{name}.stl")

    # 4. Save named multi-part .FCStd project INCLUDING all Reference_Components
    doc = FreeCAD.newDocument("Enclosure")
    for name, shape in [("LowerShell", lower_shell_shape), ("Lid", lid_shape)]:
        obj = doc.addObject("Part::Feature", name)
        obj.Shape = shape
    ref_grp = doc.addObject("App::DocumentObjectGroup", "Reference_Components")
    for comp_name, comp_shape in placed_reference_components.items():
        ref_obj = doc.addObject("Part::Feature", comp_name)
        ref_obj.Shape = comp_shape
        ref_grp.addObject(ref_obj)
    doc.recompute()
    doc.saveAs("out/enclosure.FCStd")
except Exception:
    traceback.print_exc()
    sys.exit(1)
```

### Package Assembled `.FCStd` With Input STEP/STL Components (From CadQuery / OpenSCAD)
Run with `freecad.cmd export_freecad.py` (or `freecadcmd export_freecad.py`;
deliver the script if FreeCAD is not installed locally). Always place enclosure
parts in **assembled pose** and embed every input STEP/STL file inside
`Reference_Components` at its exact mounted placement for fit-and-finish review:
```python
import sys, traceback, FreeCAD, Part

try:
    doc = FreeCAD.newDocument("Enclosure")
    # 1. Enclosure shells in assembled pose (not flipped for printing)
    for name, step_path in [("LowerShell", "out/lower_shell_assembled.step"),
                            ("Lid", "out/lid_assembled.step")]:
        obj = doc.addObject("Part::Feature", name)
        obj.Shape = Part.read(step_path)

    # 2. Embed every provided input STEP/STL at its exact mounted placement
    ref_grp = doc.addObject("App::DocumentObjectGroup", "Reference_Components")
    for comp_name, src_path, placement in INPUT_COMPONENTS:
        ref_obj = doc.addObject("Part::Feature", comp_name)
        ref_obj.Shape = Part.read(src_path)
        ref_obj.Placement = placement  # FreeCAD.Placement(pos, rot)
        ref_grp.addObject(ref_obj)

    doc.recompute()
    doc.saveAs("out/enclosure.FCStd")
except Exception:
    traceback.print_exc()
    sys.exit(1)
```

## 4. OpenSCAD Patterns

OpenSCAD lacks native Python assertions on volume, so expose a debug mode flag
and verify with an external check (e.g., `openscad -o collision.stl -D check_collisions=true model.scad`
and verify the resulting mesh has zero triangles / empty geometry):

```openscad
check_collisions = false;

module lower_shell() {
    // Always wrap walls + support beams + standoffs + ribs inside ONE top-level
    // difference() so port cutouts and cable passages are subtracted LAST.
    difference() {
        union() {
            outer_walls_and_floor();
            internal_divider_walls();
            pcb_support_beams_and_standoffs();
            stiffening_ribs();
        }
        all_port_cutouts();
        all_interboard_cable_passages();
    }
}

module collision_check() {
    union() {
        intersection() { lower_shell(); pcb_swept_volume(); }
        intersection() { lower_shell(); all_interboard_cable_passages(); }
        intersection() { lower_shell(); all_port_cutouts(); }
    }
}

if (check_collisions) {
    collision_check();
} else {
    lower_shell();
}
```
