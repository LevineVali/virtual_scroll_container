# VirtualScrollContainer

![Godot 4](https://img.shields.io/badge/Godot-4.x-478CBF?style=flat-square&logo=godot-engine&logoColor=white)
![Language](https://img.shields.io/badge/Language-DE%20%7C%20EN-2E8B57?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-blue?style=flat-square)

> **Language / Sprache:** [🇬🇧 English](#english) &nbsp;|&nbsp; [🇩🇪 Deutsch](#deutsch)

---

<a id="english"></a>

## 🇬🇧 English

### VirtualScrollContainer (Godot 4 Add-on)

A virtual scroll and layout container for Godot 4 with culling/virtualization, flexible grid and axis layout, mouse/touch drag scrolling, inertia, and a tiled parallax background.

#### Feature List

- **Virtualization & Culling:** Adds items inside the visible area to the scene tree and removes items outside it to keep large lists and grids performant.
- **Unified Layout & Axis Control:** Controls both item arrangement and allowed scroll axes via `VERTICAL`, `HORIZONTAL`, and `GRID` through `grid_type`.
- **Flexible Grid Sizing:** Supports `FIXED_COLUMNS`, `FIXED_ROWS`, and `AUTO`, plus optional uniform cell sizes per column and row.
- **Spacing & Size:** Supports overridden or automatic item sizes as well as separate controls for item spacing, inner container padding, item margin, and scroll bounds.
- **Mouse & Touch Input:** Supports dragging via mouse, mouse wheel, and touch including dead zones and configurable scroll bounds.
- **Inertia:** Provides optional momentum scrolling with configurable friction and release timing.
- **Tiled Parallax Background:** Draws a tiled background texture when needed with configurable offset, spacing, scale, scroll factor, and parallax depth.
- **Inspector:** An `EditorInspectorPlugin` conditionally hides unused properties based on the current configuration.
- **Runtime API:** Adding and removing `Control` items at runtime is supported via `add_item()` and `remove_item()`.

#### Inspector Properties

- **Layout:**
    - `grid_type`: Sets the layout arrangement and allowed scroll axis (`VERTICAL`, `HORIZONTAL`, `GRID`).
- **Grid:**
    - `grid_dimension_mode`: For `GRID`, determines whether columns or rows are fixed or calculated automatically from the item count (`FIXED_COLUMNS`, `FIXED_ROWS`, `AUTO`).
    - `columns`: Number of columns when using `FIXED_COLUMNS` (minimum `1`).
    - `rows`: Number of rows when using `FIXED_ROWS` (minimum `1`).
    - `uniform_grid_cells`: Sizes cells uniformly per column and row based on the largest cell in each column or row.
- **Items & Spacing:**
    - `override_item_size`: Sets whether item sizes are overridden by `item_size`.
    - `item_size`: Overrides individual item sizes or acts as a fallback.
    - `item_spacing`: Spacing between adjacent cells (`x` = horizontal, `y` = vertical).
    - `padding`: Inner padding between container edges and content (`x` = left, `y` = top, `z` = right, `w` = bottom).
    - `margin`: Outer margin around each item within its cell (`x` = left, `y` = top, `z` = right, `w` = bottom).
- **Culling:**
    - `cull_margin`: Expands the visibility bounds based on the container's `size` (`x` = left and right, `y` = top and bottom).
- **Scrolling & Drag:**
    - `scroll_factor`: Multiplier for scroll speed (`1.0` = 1 px scroll offset per 1 px pointer movement).
    - `mouse_wheel_multiplier`: Scales `scroll_factor` per mouse wheel step.
    - `drag_dead_zone`: Minimum distance in pixels from the start point before mouse drag begins scrolling.
    - `touch_drag_dead_zone`: Minimum distance in pixels from the start point before touch drag begins scrolling.
    - `clamp_scroll`: Clamps the scroll position to calculated min/max bounds.
    - `scroll_margin`: Extra margin applied to the scroll bounds (`x` = left, `y` = top, `z` = right, `w` = bottom).
    - `inertia_enabled`: Enables momentum scrolling after releasing mouse or touch.
    - `scroll_friction`: Damping rate controlling how quickly scroll velocity slows down over time.
    - `inertia_release_window`: Maximum time in seconds after the last movement during which inertia is kept on release.
- **Background:**
    - `background_texture`: Background texture.
    - `background_tint`: Color tint of the background texture.
    - `background_offset`: Base offset of the background texture in pixels.
    - `background_margin`: Spacing between background instances (`x` = left, `y` = top, `z` = right, `w` = bottom).
    - `background_scale`: Base scale of the background texture.
    - `background_scroll_factor`: Factor by which `scroll_pos` affects background movement (`1.0` = 1:1 with `scroll_pos`).
    - `background_depth`: Parallax depth in percent (`100%` = factor `1.0`). Uniformly scales `background_scale`, `background_margin`, and `background_scroll_factor`.

#### Installation & Setup

1. Download the add-on.
2. In Godot, open **Project -> Project Settings -> Plugins** and enable the plugin.
3. Add a `VirtualScrollContainer` node to your scene and place your `Control` items as children or add them at runtime via `add_item()`.

---

<a id="deutsch"></a>

## 🇩🇪 Deutsch

### VirtualScrollContainer (Godot 4 Add-on)

Ein virtueller Scroll- und Layout-Container für Godot 4 mit Culling/Virtualisierung, flexiblem Raster- und Achsen-Layout, Maus-/Touch-Drag-Scrolling, Trägheit und einem gekachelten Parallax-Hintergrund.

#### Featureliste

- **Virtualisierung & Culling:** Hängt Elemente innerhalb des sichtbaren Bereichs in den Scene-Tree ein und entfernt Elemente außerhalb, um große Listen und Grids performant zu halten.
- **Einheitliche Layout- & Achsensteuerung:** Steuert sowohl Anordnung als auch erlaubte Scroll-Achsen über `VERTICAL`, `HORIZONTAL` und `GRID` via `grid_type`.
- **Flexible Grid-Dimensionierung:** Unterstützt `FIXED_COLUMNS`, `FIXED_ROWS` und `AUTO` sowie optionale einheitliche Zellengrößen pro Spalte und Zeile.
- **Abstände & Größe:** Unterstützt überschriebene oder automatische Item-Größen sowie getrennte Steuerung für Item-Abstände, inneren Container-Rand, Item-Rand und Scroll-Grenzen.
- **Maus- & Touchsteuerung:** Unterstützt Drag mittels Maus, Mausrad und Touch inklusive Dead Zones und einstellbarer Scroll-Grenzen.
- **Trägheit:** Bietet optional auslaufendes Scrollen mit einstellbarer Trägheit.
- **Gekachelter Parallax-Hintergrund:** Zeichnet bei Bedarf eine gekachelte Textur als Hintergrund; Größe, Abstand, Scroll-Faktor und Parallax-Tiefe sind einstellbar.
- **Inspector:** Ein `EditorInspectorPlugin` blendet nicht genutzte Felder kontextabhängig aus.
- **Laufzeit-API:** Hinzufügen und Entfernen von `Control`-Elementen wird zur Laufzeit über `add_item()` und `remove_item()` unterstützt.

#### Inspector-Eigenschaften

- **Layout:**
    - `grid_type`: Legt Layout-Anordnung und erlaubte Scroll-Achse fest (`VERTICAL`, `HORIZONTAL`, `GRID`).
- **Grid:**
    - `grid_dimension_mode`: Bestimmt bei `GRID`, ob Spalten oder Zeilen fest vorgegeben oder automatisch aus der Elementanzahl berechnet werden (`FIXED_COLUMNS`, `FIXED_ROWS`, `AUTO`).
    - `columns`: Anzahl der Spalten bei `FIXED_COLUMNS` (mindestens `1`).
    - `rows`: Anzahl der Reihen bei `FIXED_ROWS` (mindestens `1`).
    - `uniform_grid_cells`: Bemisst Zellen spalten- und zeilenweise einheitlich anhand der größten Zelle in der jeweiligen Spalte bzw. Zeile.
- **Items & Spacing:**
    - `override_item_size`: Legt fest, ob die Elementgröße durch `item_size` überschrieben wird.
    - `item_size`: Überschreibt die Einzelgröße der Elemente oder dient als Fallback.
    - `item_spacing`: Abstand zwischen benachbarten Zellen (`x` = horizontal, `y` = vertikal).
    - `padding`: Innerer Rand zwischen Containerkanten und Inhalten (`x` = links, `y` = oben, `z` = rechts, `w` = unten).
    - `margin`: Außenabstand um jedes einzelne Element innerhalb seiner Zelle (`x` = links, `y` = oben, `z` = rechts, `w` = unten).
- **Culling:**
    - `cull_margin`: Erweitert die Sichtbarkeitsgrenze auf Basis der Container-`size` (`x` = links und rechts, `y` = oben und unten).
- **Scrolling & Drag:**
    - `scroll_factor`: Multiplikator für die Scroll-Geschwindigkeit (`1.0` = 1 px Scroll-Versatz pro 1 px Zeigerbewegung).
    - `mouse_wheel_multiplier`: Gewichtet `scroll_factor` pro Mausrad-Schritt.
    - `drag_dead_zone`: Mindestdistanz in Pixeln ab Startpunkt, bevor Maus-Drag scrollt.
    - `touch_drag_dead_zone`: Mindestdistanz in Pixeln ab Startpunkt, bevor Touch-Drag scrollt.
    - `clamp_scroll`: Begrenzt die Scroll-Position auf berechnete Min-/Max-Grenzen.
    - `scroll_margin`: Zusätzlicher Rand für die Scroll-Grenzen (`x` = links, `y` = oben, `z` = rechts, `w` = unten).
    - `inertia_enabled`: Aktiviert auslaufendes Scrollen nach dem Loslassen von Maus oder Touch.
    - `scroll_friction`: Dämpfungsrate, wie stark die Scroll-Geschwindigkeit über die Zeit abgebremst wird.
    - `inertia_release_window`: Maximale Zeit in Sekunden nach der letzten Bewegung, in der Trägheit beim Loslassen erhalten bleibt.
- **Background:**
    - `background_texture`: Hintergrundtextur.
    - `background_tint`: Farbtönung der Hintergrundtextur.
    - `background_offset`: Basisversatz der Hintergrundtextur in Pixeln.
    - `background_margin`: Abstand zwischen Hintergrundinstanzen (`x` = links, `y` = oben, `z` = rechts, `w` = unten).
    - `background_scale`: Grundskalierung der Hintergrundtextur.
    - `background_scroll_factor`: Faktor, mit dem `scroll_pos` die Hintergrundbewegung beeinflusst (`1.0` = 1:1 mit `scroll_pos`).
    - `background_depth`: Parallax-Tiefe in Prozent (`100 %` = Faktor `1.0`). Skaliert `background_scale`, `background_margin` und `background_scroll_factor` einheitlich.

#### Installation & Einrichtung

1. Add-on herunterladen.
2. Öffne in Godot **Projekt -> Projekteinstellungen -> Plugins** und aktiviere das Plugin.
3. Füge in deiner Szene eine `VirtualScrollContainer`-Node hinzu und platziere deine `Control`-Einträge als Kinder oder füge sie zur Laufzeit über `add_item()` hinzu.
