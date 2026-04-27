# Region Viewer

A [Godot 4](https://godotengine.org/) editor plugin that lists all `#region` markers in the currently open script and lets you jump to any of them with a single click.

---

## Features

- Automatically scans the active script for `#region` markers
- Updates the list in real time as you type
- Switches to the correct region list when you change the active script
- Click any region in the panel to jump directly to that line
- Unfolds folded regions automatically on navigation

---

## Installation

1. Download or clone this repository into your project's `addons/` folder:

```
your_project/
└── addons/
    └── region-viewer/
        ├── plugin.cfg
        └── plugin.gd
```

2. Open your project in the Godot editor.
3. Go to **Project → Project Settings → Plugins**.
4. Find **Region Viewer** in the list and set it to **Enabled**.

---

## Usage

1. Open any GDScript file in the Godot script editor.
2. In the left dock, find the **Regions** panel.
3. All `#region` markers in the current script are listed automatically.
4. Click any entry to jump to that region in the script editor.

---

## Defining Regions

Use standard GDScript region syntax:

```gdscript
#region My Region Name
func my_function():
    pass
#endregion
```

Regions without a name are shown as `Unnamed Region - Line: N`.

---

## Requirements

- Godot **4.x**

---

## plugin.cfg

```ini
[plugin]
name="Region Viewer"
description="Shows #region blocks"
author="Joy Maxima"
version="1.0"
script="plugin.gd"
```

---

## License

MIT License. See [LICENSE](LICENSE) for details.
