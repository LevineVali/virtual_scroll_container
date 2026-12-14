VirtualScrollContainer (Godot 4 Add-on)

Ein virtueller Scroll- und Layout-Container für Godot 4 mit Culling/Virtualisierung, flexiblem Raster- und Achsen-Layout, Maus-/Touch-Drag-Scrolling, Trägheit und einem gekachelten Parallax-Hintergrund.

Featureliste:
	- Virtualisierung & Culling: Hängt Elemente innerhalb des sichtbaren Bereichs in den Scene-Tree ein und entfernt Elemente außerhalb, um große Listen und Grids performant zu halten.
	- Einheitliche Layout- & Achsensteuerung: Steuert sowohl Anordnung als auch erlaubte Scroll-Achsen über VERTICAL, HORIZONTAL und GRID via grid_type.
	- Flexible Grid-Dimensionierung: Unterstützt FIXED_COLUMNS, FIXED_ROWS und AUTO sowie optionale einheitliche Zellengröße pro Spalte und Zeile.
	- Abstände & Größe: Unterstützt überschriebene und automatische Item-Größen sowie getrennte Steuerung für Item-Abstände, inneren Container-Rand, Item-Rand und Scroll-Grenzen.
	- Maus- & Touchsteuerung: Unterstützt Drag mittels Maus, Mausrad und Touch. Scroll-Grenzen sind einstellbar.
	- Trägheit: Bietet optional auslaufendes Scrollen mit einstellbarer Trägheit.
	- Gekachelter Parallax-Hintergrund: Zeichnet bei Bedarf gekachelt eine Texture als Hintergrund. Größe, Abstand und Scrollfactor sind einstellbar und eine einfache Parallax-Einstellung wird ebenfalls angeboten.
	- Inspector: Ein EditorInspectorPlugin blendet nicht genutzte Felder kontextabhängig aus.
	- Laufzeit-API: Hinzufügen und Entfernen von Control-Elemente wird zur Laufzeit unterstützt.


Inspector-Eigenschaften:
	- Layout:
		- grid_type: Legt Layout-Anordnung und erlaubte Scroll-Achse fest.
	- Grid:
		- grid_dimension_mode: Bestimmt bei GRID, ob Spalten oder Zeilen fest vorgegeben oder automatisch aus der Elementanzahl berechnet werden.
		- columns: Anzahl der Spalten bei FIXED_COLUMNS (mindestens 1).
		- rows: Anzahl der Reihen bei FIXED_ROWS (mindestens 1).
		- uniform_grid_cells: Bemisst Zellen spalten- und zeilenweise einheitlich anhand der größten Zelle in der jeweiligen Spalte bzw. Zeile.
	- Items & Spacing:
		- override_item_size: Legt fest, ob die Elementgröße überschrieben wird.
		- item_size: Überschreibt die Einzelgröße der Elemente, oder dient als Fallback.
		- item_spacing: Abstand zwischen benachbarten Zellen (x = horizontal, y = vertikal).
		- padding: Innerer Rand zwischen Containerkanten und Inhalte (x = links, y = oben, z = rechts, w = unten).
		- margin: Außenabstand um jedes einzelne Element innerhalb seiner Zelle (x = links, y = oben, z = rechts, w = unten).
	- Culling:
		- cull_margin: Erweitert die Sichtbarkeitsgrenze auf Basis der Container-size (x = links und rechts, y = oben und unten).
	- Scrolling & Drag:
		- scroll_factor: Multiplikator für Scroll-Geschwindigkeit (1.0 = 1 Pixel Scroll-Versatz pro 1 Pixel Zeigerbewegung)
		- mouse_wheel_multiplier: Gewichtet scroll_factor pro Mausrad-Schritt
		- drag_dead_zone: Mindestdistanz in Pixeln ab Startpunkt, bevor Maus-Drag scrollt.
		- touch_drag_dead_zone: Mindestdistanz in Pixel ab Startpunkt, bevor Touch-Drag scrollt.
		- clamp_scroll: Begrenzt die Scroll-Position.
		- scroll_margin: Zusätzlicher Rand für die Scroll-Grenze (x = links, y = oben, z = rechts, w = unten).
		- inertia_enabled: Aktiviert auslaufendes Scrollen nach dem Loslassen von Maus oder Touch.
		- scroll_friction: Dämpfungsrate, wie stark die Scroll-Geschwindigkeit über die Zeit abgebremst wird.
		- inertia_release_window: Maximale Zeit in Sekunden nach der letzten Bewegung, in der Trägheit beim Loslassen erhalten bleibt.
	- Background:
		- background_texture: Hintergrundtextur.
		- background_tint: Farbtönung der Hintergrundtextur.
		- background_offset: Basisversatz der Hintergrundtextur in Pixeln.
		- background_margin: Abstand zwischen Hintergrundinstanzen (x = links, y = oben, z = rechts, w = unten).
		- background_scale: Grundskalierung der Hintergrundtextur.
		- background_scroll_factor: Multiplikator für Scroll-Geschwindigkeit des Hintergrundes (1.0 = 1 Pixel Scroll-Versatz pro 1 Pixel Zeigerbewegung).
		- background_depth: Parallax-Tiefe in Prozent (100% = Faktor 1.0). Skaliert background_scale, background_maring und background_scroll_factor einheitlich.


Installation & Einrichtung:
	1. Add-on herunterladen.
	2. Öffne in Godot Projekt -> Projekteinstellungen -> Plugins und aktiviere das Plugin.
	3. Füg in deiner Szene eine VirtualScrollContainer-Node hinzu und platziere deine Control-Einträge als Kinder oder füge sie zur Laufzeit über add_item() hinzu.
