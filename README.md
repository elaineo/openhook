# Light-String Hook for 1/2" PVC Pipe

A 3D-printable inverted hook with a slip-joint socket that fits over 1/2" PVC pipe. Use it to lift Christmas light strings.

## Prompt

> generate an OpenSCAD file for an inverted hook that mounts onto a 1/2" pvc pipe using a slip joint. this hook will be used to lift christmas light strings. Render the image and verify that it looks correct.

## Files

| File | Description |
| --- | --- |
| `light_hook.scad` | Parametric OpenSCAD model (all dimensions in mm) |
| `light_hook.png` | Isometric render |
| `light_hook_side.png` | Side render |

## Renders

![Isometric view](light_hook.png)

![Side view](light_hook_side.png)

## Setup

### 1. Install OpenSCAD

- **macOS:** download from <https://openscad.org/downloads.html> and drag `OpenSCAD.app` into `/Applications`.
- **Windows:** download the installer from the same page.
- **Linux:** `sudo apt install openscad` (or your distro's equivalent).

Verify the install:

```sh
/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD --version   # macOS
openscad --version                                             # Linux / Windows (if on PATH)
```

### 2. Open and customize the model

Open `light_hook.scad` in OpenSCAD. The top of the file has parameters you can change:

| Parameter | Default | Purpose |
| --- | --- | --- |
| `pipe_od` | 21.3 | 1/2" PVC outside diameter (0.840") |
| `clearance` | 0.8 | Diametric slip-fit clearance. Increase if the pipe is tight. |
| `socket_len` | 40 | Socket depth over the pipe |
| `socket_wall` | 4 | Socket wall thickness |
| `floor_t` | 4 | Solid stop the pipe end rests on |
| `screw_d` | 3.4 | Set-screw hole (#6 / M3 clearance) |
| `wire_r` | 4.5 | Hook bar radius (9 mm stock) |
| `arm_drop` | 35 | Shank length below the socket |
| `bowl_r` | 25 | Radius of the J bend |
| `tip_angle` | 60 | Where the tip ends, in degrees |

### 3. Render the images (optional)

Preview in the OpenSCAD window with **F5**, or render a full mesh with **F6**.

To regenerate the PNGs from the command line:

```sh
OS=/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD   # or `openscad` on Linux/Windows

$OS -o light_hook.png --imgsize=1000,800 --colorscheme=Tomorrow \
    --camera=0,0,-20,55,0,25,300 --viewall --autocenter light_hook.scad

$OS -o light_hook_side.png --imgsize=1000,800 --colorscheme=Tomorrow \
    --camera=0,0,-20,90,0,0,300 --viewall --autocenter light_hook.scad
```

### 4. Export for printing

```sh
openscad -o light_hook.stl light_hook.scad
```

Import the STL into your slicer.

### 5. Print settings

- Print with the pole axis (socket) vertical, as shown in the renders. This gives the strongest wall orientation.
- Use PETG or nylon instead of PLA for a load-bearing hook.
- Use 4 or more perimeters and 40% or higher infill for the hook arm.

### 6. Assemble and test

1. Slide the socket over the end of the 1/2" PVC pipe until the pipe bottoms out on the floor.
2. Tighten a #6 or M3 screw through the set-screw hole to lock the hook to the pipe.
3. Test the fit before use. Adjust `clearance` if the joint is too tight or too loose.
4. Test the load with a light string before lifting anything heavier. The printed part has not been load-tested.

## Notes

- The hook opens downward, so it can catch a gutter or rail from below. The pole enters the socket from below, and the hook sits at the top of the pole. To change the opening direction, edit the `path` definition in the SCAD file and move the `socket()` module to match.
- The renders confirm the geometry, not fit or strength. Verify both with a physical print.
