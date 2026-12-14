class_name VirtualScrollContainer
extends Control

enum GridType
{
	GRID,
	VERTICAL,
	HORIZONTAL
}

enum GridDimensionMode
{
	## [br]Feste Anzahl an Spalten. Die Anzahl der Zeilen wird aus Elementanzahl und Spalten berechnet.[br]
	## [br][i]Fixed number of columns. The number of rows is calculated from the item count and column count.[/i][br]
	FIXED_COLUMNS,
	## [br]Feste Anzahl an Reihen. Die Anzahl der Spalten wird aus Elementanzahl und Reihen berechnet.[br]
	## [br][i]Fixed number of rows. The number of columns is calculated from the item count and row count.[/i][br]
	FIXED_ROWS,
	## [br]Spalten- und Zeilenanzahl wird automatisch aus der Elementanzahl berechnet.[br]
	## [br][i]Column and row counts are calculated automatically from the item count.[/i][br]
	AUTO
}

#region Exports

@export_group("Layout")
## Legt Layout-Anordnung und Scroll-Richtung fest.[br][br]
## [i]Sets the layout arrangement and scroll direction.[/i]
@export var grid_type: GridType = GridType.VERTICAL:
	set(value):
		grid_type = value
		_mark_layout_as_dirty()

@export_group("Grid")
## Legt fest, ob bei [member GridType][b].GRID[/b] Spalten oder Zeilen fest vorgegeben oder automatisch ermittelt werden.[br][br]
## [i]Determines whether columns or rows are fixed or calculated automatically when using [member GridType][b].GRID[/b][/i].[br]
@export var grid_dimension_mode: GridDimensionMode = GridDimensionMode.FIXED_COLUMNS:
	set(value):
		grid_dimension_mode = value
		_mark_layout_as_dirty()
## Anzahl der Spalten bei [member GridDimensionMode][b].FIXED_COLUMNS[/b] (mindestens 1).[br][br]
## [i]Number of columns when using [member GridDimensionMode][b].FIXED_COLUMNS[/b] (minimum of 1).[/i]
@export var columns: int = 1:
	set(value):
		columns = maxi(1, value)
		_mark_layout_as_dirty()
## Anzahl der Reihen bei [member GridDimensionMode][b].FIXED_ROWS[/b] (mindestens 1).[br][br]
## [i]Number of rows when using [member GridDimensionMode][b].FIXED_ROWS[/b] (minimum of 1).[/i]
@export var rows: int = 0:
	set(value):
		rows = maxi(1, value)
		_mark_layout_as_dirty()
## Legt fest, ob Rasterzellen spalten- und zeilenweise einheitlich anhand der größten Zellen in der jeweiligen Spalte bzw. Zeile bemessen werden.[br][br]
## [i]Determines whether grid cells are sized uniformly per column and row based on the largest cell in each column and row.[/i]
@export var uniform_grid_cells: bool = false:
	set(value):
		uniform_grid_cells = value
		_mark_layout_as_dirty()

@export_group("Items & Spacing")
## Legt fest, ob die Größe der Elemente durch [member item_size] überschrieben wird.[br][br]
## [i]Determines whether item sizes are overridden by [member item_size].[/i]
@export var override_item_size: bool = false:
	set(value):
		override_item_size = value
		_mark_layout_as_dirty()
## Überschreibt die Einzelgröße der Elemente, wenn [member override_item_size] aktiv ist (oder als Fallback).[br][br]
## [i]Overrides individual item sizes when [member override_item_size] is enabled (or acts as a fallback).[/i]
@export var item_size: Vector2 = Vector2.ZERO:
	set(value):
		item_size = value
		_mark_layout_as_dirty()
## Abstand zwischen benachbarten Elementen/Zellen (x = horizontal, y = vertikal).[br][br]
## [i]Spacing between adjacent items/cells (x = horizontal, y = vertical).[/i]
@export var item_spacing: Vector2 = Vector2.ZERO:
	set(value):
		item_spacing = value
		_mark_layout_as_dirty()
## Innerer Rand zwischen den Inhalten und den Kanten des Containers (x = links, y = oben, z = rechts, w = unten).[br][br]
## [i]Inner padding between the content and the edges of the container (x = left, y = top, z = right, w = bottom).[/i]
@export var padding: Vector4 = Vector4.ZERO:
	set(value):
		padding = value
		_mark_layout_as_dirty()
## Außenabstand um jedes einzelne Element innerhalb seiner Zelle (x = links, y = oben, z = rechts, w = unten).[br][br]
## [i]Outer margin around each individual item inside its cell (x = left, y = top, z = right, w = bottom).[/i]
@export var margin: Vector4 = Vector4.ZERO:
	set(value):
		margin = value
		_mark_layout_as_dirty()

@export_group("Culling")
## Erweitert den sichtbaren Bereich für das Culling um den angegebenen Pixelwert auf Basis der Container-[member size].[br][br]
## [i]Expands the visibility culling bounds by the given pixel margin based on the container's [member size].[/i]
@export var cull_margin: Vector2:
	set(value):
		cull_margin = value
		_mark_layout_as_dirty()

@export_group("Scrolling & Drag")
## Multiplikator für die Scroll-Geschwindigkeit (1.0 entspricht 1 Pixel Scroll-Versatz pro 1 Pixel Zeigerbewegung).[br][br]
## [i]Multiplier for scroll speed (1.0 means 1 pixel of scroll offset per 1 pixel of pointer movement).[/i]
@export var scroll_factor: float = 1.0
## Multiplikator, mit dem [member scroll_factor] bei jedem Mausrad-Schritt gewichtet wird.[br][br]
## [i]Multiplier applied to [member scroll_factor] for each mouse wheel step.[/i]
@export var mouse_wheel_multiplier: float = 10.0
@export_subgroup("Dead Zones")
## Mindestdistanz in Pixeln ab dem Startpunkt, bevor Maus-Ziehen das Scrollen auslöst.[br][br]
## [i]Minimum distance in pixels from the starting point before mouse dragging starts scrolling.[/i]
@export var drag_dead_zone: float = 5.0
## Mindestdistanz in Pixeln ab dem Startpunkt, bevor Touch-Ziehen das Scrollen auslöst.[br][br]
## [i]Minimum distance in pixels from the starting point before touch dragging starts scrolling.[/i]
@export var touch_drag_dead_zone: float = 12.0
@export_subgroup("Bounds")
## Begrenzt die Scroll-Position auf die berechneten Grenzen (für Maus, Mausrad und Touch).[br][br]
## [i]Clamps the scroll position to the calculated bounds (for mouse, wheel, and touch).[/i]
@export var clamp_scroll: bool = false:
	set(value):
		clamp_scroll = value
		_mark_layout_as_dirty()
## Zusätzlicher Rand für die Scroll-Grenzen (x = links, y = oben, z = rechts, w = unten).[br][br]
## [i]Additional margin applied to the scroll bounds (x = left, y = top, z = right, w = bottom).[/i]
@export var scroll_margin: Vector4 = Vector4.ZERO:
	set(value):
		scroll_margin = value
		_mark_layout_as_dirty()
@export_subgroup("Inertia")
## Aktiviert auslaufendes Scrollen (Trägheit) nach dem Loslassen von Maus oder Finger.[br][br]
## [i]Enables momentum scrolling (inertia) after releasing the mouse or finger.[/i]
@export var inertia_enabled: bool = true
## Dämpfungsfaktor, wie stark die Scroll-Geschwindigkeit über die Zeit abgebremst wird.[br][br]
## [i]Damping rate controlling how quickly scroll velocity slows down over time.[/i]
@export var scroll_friction: float = 4.0
## Maximale Zeitspanne in Sekunden nach der letzten Bewegung, in der beim Loslassen noch Trägheit übernommen wird.[br][br]
## [i]Maximum time window in seconds after the last movement during which inertia is preserved on release.[/i]
@export var inertia_release_window: float = 0.1

@export_group("Background")
## Hintergrundtextur, die gekachelt im Container gezeichnet wird.[br][br]
## [i]Background texture drawn tiled inside the container.[/i]
@export var background_texture: Texture2D:
	set(value):
		background_texture = value
		queue_redraw()
## Farbtönung, mit der die Hintergrundtextur gezeichnet wird.[br][br]
## [i]Color tint applied when drawing the background texture.[/i]
@export var background_tint: Color = Color.WHITE:
	set(value):
		background_tint = value
		queue_redraw()
## Basisversatz der Hintergrundtextur in Pixeln.[br][br]
## [i]Base offset of the background texture in pixels.[/i]
@export var background_offset: Vector2:
	set(value):
		background_offset = value
		queue_redraw()
## Abstand zwischen gekachelten Hintergrund-Instanzen (x = links, y = oben, z = rechts, w = unten).[br][br]
## [i]Spacing between tiled background instances (x = left, y = top, z = right, w = bottom).[/i]
@export var background_margin: Vector4 = Vector4.ZERO:
	set(value):
		background_margin = value
		queue_redraw()
## Grundskalierung der Hintergrundtextur.[br][br]
## [i]Base scale of the background texture.[/i]
@export var background_scale: Vector2 = Vector2.ONE:
	set(value):
		background_scale = value
		queue_redraw()
## Faktor, mit dem [member scroll_pos] auf die Hintergrundbewegung wirkt (1.0 = 1:1 mit dem Scroll-Versatz).[br][br]
## [i]Factor controlling how [member scroll_pos] affects background movement (1.0 = 1:1 with scroll offset).[/i]
@export var background_scroll_factor: float = 1.0:
	set(value):
		background_scroll_factor = value
		queue_redraw()
## Parallax-Tiefe in Prozent (100 % = Faktor 1.0), die einheitlich auf [member background_scale], [member background_margin] und [member background_scroll_factor] wirkt.[br][br]
## [i]Parallax depth in percent (100% = factor 1.0) uniformly scaling [member background_scale], [member background_margin], and [member background_scroll_factor].[/i]
@export_range(1.0, 500.0, 1.0, "or_greater", "suffix:%") var background_depth: float = 100.0:
	set(value):
		background_depth = value
		queue_redraw()

#endregion

#region Stats & Data

var wheel_scroll_offset: Vector2 = Vector2.ZERO
var scroll_pos: Vector2 = Vector2.ZERO
var drag_start_pos: Vector2 = Vector2.ZERO
var drag_start_scroll_pos: Vector2 = Vector2.ZERO
var is_mouse_down: bool = false
var drag_threshold_passed: bool = false
var dragged_entry: VirtualScrollEntry = null

var is_touch_down: bool = false
var touch_drag_threshold_passed: bool = false
var active_touch_index: int = -1
var touch_drag_start_pos: Vector2 = Vector2.ZERO
var touch_drag_start_scroll_pos: Vector2 = Vector2.ZERO

var scroll_min_pos: Vector2 = Vector2.ZERO
var scroll_max_pos: Vector2 = Vector2.ZERO
var scroll_velocity: Vector2 = Vector2.ZERO
var last_drag_pos: Vector2 = Vector2.ZERO
var last_drag_time_usec: int = 0

var is_layout_dirty: bool = false
var is_positions_dirty: bool = false
var entries: Array[VirtualScrollEntry] = []

#endregion

#region Engine Calls

## Initialisiert Clipping, erfasst vorhandene Kind-Nodes als Einträge und markiert das Layout als neu zu berechnen.[br][br]
## [i]Initializes clipping, registers existing child nodes as entries, and marks the layout as dirty.[/i]
func _ready() -> void:
	clip_contents = true
	
	var child_count: int = get_child_count()
	var next_index: int = 0
	
	for i: int in child_count:
		var child: Node = get_child(i)
		if child:
			var entry: VirtualScrollEntry = VirtualScrollEntry.new()
			entry.index = next_index
			entry.node = child
			entry.is_in_tree = true
			entries.append(entry)
			next_index += 1
	
	_mark_layout_as_dirty()
	
	if background_texture != null:
		queue_redraw()

## Aktualisiert Layout, Trägheit und Sichtbarkeit der virtuellen Einträge pro Frame.[br][br]
## [i]Updates layout, inertia, and visibility of virtual entries every frame.[/i]
func _process(delta: float) -> void:
	if is_layout_dirty:
		_recalculate_layout_sizes()
		_recalculate_layout_position()
		_update_visibility()
		is_layout_dirty = false
	
	_step_inertia(delta)
	
	if is_positions_dirty:
		_update_visibility()
		is_positions_dirty = false

## Zeichnet den gekachelten Hintergrund inklusive Parallax-Skalierung und Versatz.[br][br]
## [i]Draws the tiled background including parallax scaling and offset.[/i]
func _draw() -> void:
	if background_texture == null:
		return
	
	if background_depth <= 0.0:
		return
	
	if size.x <= 0.0 or size.y <= 0.0:
		return
	
	var tex_w: float = background_texture.get_width()
	var tex_h: float = background_texture.get_height()
	
	if tex_w <= 0.0 or tex_h <= 0.0:
		return
	
	var depth: float = background_depth * 0.01
	
	var eff_scale: Vector2 = background_scale * depth
	var eff_margin: Vector4 = background_margin * depth
	var eff_scroll_factor: float = background_scroll_factor * depth
	
	var scaled_tex_w: float = tex_w * eff_scale.x
	var scaled_tex_h: float = tex_h * eff_scale.y
	
	var tile_w: float = scaled_tex_w + eff_margin.x + eff_margin.z
	var tile_h: float = scaled_tex_h + eff_margin.y + eff_margin.w
	
	if tile_w <= 0.0 or tile_h <= 0.0:
		return
	
	var base_x: float = scroll_pos.x * eff_scroll_factor + background_offset.x
	var base_y: float = scroll_pos.y * eff_scroll_factor + background_offset.y
	
	var start_x: float = fmod(base_x, tile_w)
	if start_x > 0.0:
		start_x -= tile_w
	
	var start_y: float = fmod(base_y, tile_h)
	if start_y > 0.0:
		start_y -= tile_h
	
	var scaled_size: Vector2 = Vector2(scaled_tex_w, scaled_tex_h)
	var y: float = start_y
	while y < size.y:
		var x: float = start_x
		while x < size.x:
			var draw_pos: Vector2 = Vector2(x + eff_margin.x, y + eff_margin.y)
			draw_texture_rect(background_texture, Rect2(draw_pos, scaled_size), false, background_tint)
			x += tile_w
		y += tile_h

## Verarbeitet Maus- und Touch-Eingaben für Drag-Scrolling.[br][br]
## [i]Handles mouse and touch input for drag scrolling.[/i]
func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mb: InputEventMouseButton = event as InputEventMouseButton
		if mb.button_index == MOUSE_BUTTON_WHEEL_UP \
				or mb.button_index == MOUSE_BUTTON_WHEEL_DOWN \
				or mb.button_index == MOUSE_BUTTON_WHEEL_LEFT \
				or mb.button_index == MOUSE_BUTTON_WHEEL_RIGHT:
			if mb.pressed:
				var wheel_delta: Vector2 = _get_wheel_scroll_delta(mb)
				if wheel_delta != Vector2.ZERO:
					var applied_wheel: Vector2 = _apply_scroll_delta(Vector2.ZERO, wheel_delta)
					scroll_pos += applied_wheel
					if clamp_scroll:
						scroll_pos = _clamp_scroll_pos(scroll_pos)
					if is_mouse_down:
						wheel_scroll_offset += applied_wheel
					_mark_positions_as_dirty()
				accept_event()
			return
		if mb.button_index == MOUSE_BUTTON_LEFT:
			if mb.pressed:
				is_mouse_down = true
				drag_start_pos = mb.position
				drag_start_scroll_pos = scroll_pos
				dragged_entry = _get_dragged_virtual_scroll_enttry(get_viewport().gui_get_hovered_control())
				accept_event()
			else:
				is_mouse_down = false
				drag_threshold_passed = false
				_finish_pointer_drag()
				accept_event()
	elif event is InputEventMouseMotion:
		_handle_mouse_motion(event as InputEventMouseMotion)
	elif event is InputEventScreenTouch:
		_handle_screen_touch(event as InputEventScreenTouch)
	elif event is InputEventScreenDrag:
		_handle_screen_drag(event as InputEventScreenDrag)

#endregion

#region Public API

## Fügt ein [Control]-Element an der optionalen Position [param insert_at_index] hinzu.[br][br]
## [i]Adds a [Control] item at the optional [param insert_at_index] position.[/i]
func add_item(ctrl: Control, insert_at_index: int = -1) -> bool:
	if ctrl == null:
		push_error("Es wird versucht ein null-Element hinzuzufügen. Vorgang wurde abgebrochen.")
		push_error("Attempted to add a null item. Operation aborted.")
		return false
	
	var current_parent: Node = ctrl.get_parent()
	if current_parent != null:
		current_parent.remove_child(ctrl)
	
	var entry: VirtualScrollEntry = VirtualScrollEntry.new()
	entry.node = ctrl
	entry.is_in_tree = false
	
	var count: int = entries.size()
	if insert_at_index < 0 or insert_at_index >= count:
		entry.index = count
		entries.append(entry)
	else:
		entries.insert(insert_at_index, entry)
		var updated_count: int = entries.size()
		for i: int in updated_count:
			entries[i].index = i
	
	_mark_layout_as_dirty()
	
	return true

## Entfernt ein [Control]-Element aus dem Container und aktualisiert die Eintrag-Indizes.[br][br]
## [i]Removes a [Control] item from the container and updates the entry indices.[/i]
func remove_item(ctrl: Control) -> bool:
	if ctrl == null:
		push_error("Es wird versucht ein null-Element zu entfernen. Vorgang wurde abgebrochen.")
		push_error("Attempted to remove a null item. Operation aborted.")
		return false
	
	var count: int = entries.size()
	var found_idx: int = -1
	
	for i: int in count:
		var entry: VirtualScrollEntry = entries[i]
		if entry != null and entry.node == ctrl:
			found_idx = i
			break
	
	if found_idx < 0:
		push_warning("Das zu entfernende Element wurde nicht gefunden.\nVorgang wurde abgebrochen.")
		return false
	
	var removed_entry: VirtualScrollEntry = entries[found_idx]
	if dragged_entry == removed_entry:
		dragged_entry = null
	
	if removed_entry.node != null and removed_entry.node.get_parent() == self:
		remove_child(removed_entry.node)
	
	entries.remove_at(found_idx)
	
	var remaining_count: int = entries.size()
	for i: int in remaining_count:
		entries[i].index = i
	
	_mark_layout_as_dirty()
	
	return true

#endregion

#region Layout & Visibility

## Markiert das Gesamtlayout als veraltet, damit Größen und Positionen neu berechnet werden.[br][br]
## [i]Marks the overall layout as dirty so sizes and positions are recalculated.[/i]
func _mark_layout_as_dirty() -> void:
	is_layout_dirty = true

## Markiert nur die Positions- und Sichtbarkeitsberechnung als veraltet.[br][br]
## [i]Marks only position and visibility calculations as dirty.[/i]
func _mark_positions_as_dirty() -> void:
	is_positions_dirty = true

## Ermittelt die effektive Größe eines Elements unter Berücksichtigung von [member override_item_size] und Fallbacks.[br][br]
## [i]Resolves the effective size of an item considering [member override_item_size] and fallbacks.[/i]
func _get_item_effective_size(ctrl: Control) -> Vector2:
	if override_item_size:
		return item_size
	if ctrl.size.x > 0.0 and ctrl.size.y > 0.0:
		return ctrl.size
	if ctrl.custom_minimum_size.x > 0.0 and ctrl.custom_minimum_size.y > 0.0:
		return ctrl.custom_minimum_size
	return item_size

## Berechnet Item- und Zellengrößen für lineare Layouts sowie für [member GridType][b].GRID[/b].[br][br]
## [i]Calculates item and cell sizes for linear layouts as well as for [member GridType][b].GRID[/b].[/i]
func _recalculate_layout_sizes() -> void:
	var total_entries: int = entries.size()
	
	if total_entries <= 0:
		return
	
	var cell_extent_offset: Vector2 = Vector2.ZERO
	cell_extent_offset.x = margin.x + margin.z
	cell_extent_offset.y = margin.y + margin.w
	
	if grid_type == GridType.HORIZONTAL or grid_type == GridType.VERTICAL:
		for i: int in total_entries:
			var entry: VirtualScrollEntry = entries[i]
			var sz: Vector2 = _get_item_effective_size(entry.node)
			entry.item_size = sz
			entry.cell_size = sz + cell_extent_offset
	else: # GridType.GRID
		var dims: Vector2i = _resolve_grid_dimensions(total_entries)
		var eff_cols: int = maxi(1, dims.x)
		var eff_rows: int = maxi(1, dims.y)
		var max_items: int = mini(total_entries, eff_cols * eff_rows)
		
		var col_widths: Array[float] = []
		var row_heights: Array[float] = []
		
		if uniform_grid_cells:
			col_widths.resize(eff_cols)
			col_widths.fill(0.0)
			row_heights.resize(eff_rows)
			row_heights.fill(0.0)
		
		for i: int in total_entries:
			var entry: VirtualScrollEntry = entries[i]
			var sz: Vector2 = _get_item_effective_size(entry.node)
			entry.item_size = sz
			
			if i >= max_items:
				entry.cell_size = Vector2.ZERO
				continue
			
			var base_cell_size: Vector2 = sz + cell_extent_offset
			
			if uniform_grid_cells:
				var col_idx: int = i % eff_cols
				@warning_ignore("integer_division")
				var row_idx: int = i / eff_cols
				if base_cell_size.x > col_widths[col_idx]:
					col_widths[col_idx] = base_cell_size.x
				if base_cell_size.y > row_heights[row_idx]:
					row_heights[row_idx] = base_cell_size.y
			else:
				entry.cell_size = base_cell_size
		
		if uniform_grid_cells:
			for i: int in max_items:
				var entry_u: VirtualScrollEntry = entries[i]
				var col_idx_u: int = i % eff_cols
				@warning_ignore("integer_division")
				var row_idx_u: int = i / eff_cols
				entry_u.cell_size = Vector2(col_widths[col_idx_u], row_heights[row_idx_u])

## Bestimmt anhand von [param item_count] und [member grid_dimension_mode] die effektive Spalten- und Zeilenanzahl.[br][br]
## [i]Determines the effective column and row counts from [param item_count] and [member grid_dimension_mode].[/i]
func _resolve_grid_dimensions(item_count: int) -> Vector2i:
	if item_count <= 0:
		return Vector2i(1, 0)
	
	var eff_cols: int = 1
	var eff_rows: int = 1
	
	match grid_dimension_mode:
		GridDimensionMode.FIXED_COLUMNS:
			eff_cols = maxi(1, columns)
			@warning_ignore("integer_division")
			eff_rows = maxi(1, ceili(float(item_count) / float(eff_cols)))
		GridDimensionMode.FIXED_ROWS:
			eff_rows = maxi(1, rows)
			@warning_ignore("integer_division")
			eff_cols = maxi(1, ceili(float(item_count) / float(eff_rows)))
		GridDimensionMode.AUTO:
			eff_cols = maxi(1, ceili(sqrt(float(item_count))))
			@warning_ignore("integer_division")
			eff_rows = maxi(1, ceili(float(item_count) / float(eff_cols)))
	
	return Vector2i(eff_cols, eff_rows)

## Berechnet die Zielpositionen aller Zellen und Elemente und aktualisiert die Scroll-Grenzen.[br][br]
## [i]Calculates target positions for all cells and items and updates the scroll bounds.[/i]
func _recalculate_layout_position() -> void:
	var total_entries: int = entries.size()
	
	if total_entries <= 0:
		return
	
	var target_cell_positions: Array[Vector2] = []
	target_cell_positions.resize(total_entries)
	
	match grid_type:
		GridType.VERTICAL:
			_recalculate_layout_position_vertical(total_entries, target_cell_positions)
		GridType.HORIZONTAL:
			_recalculate_layout_position_horizontal(total_entries, target_cell_positions)
		GridType.GRID:
			_recalculate_layout_position_grid(total_entries, target_cell_positions)
	
	var margin_top_left: Vector2 = Vector2(margin.x, margin.y)
	for i: int in total_entries:
		var entry_out: VirtualScrollEntry = entries[i]
		var final_cell_pos: Vector2 = target_cell_positions[i]
		entry_out.cell_position = final_cell_pos
		entry_out.item_position = final_cell_pos + margin_top_left
	
	_update_scroll_bounds()
	scroll_pos = _clamp_scroll_pos(scroll_pos)

## Berechnet die Positionen für ein vertikales Layout entlang der Y-Achse.[br][br]
## [i]Calculates positions for a vertical layout along the Y axis.[/i]
func _recalculate_layout_position_vertical(total_entries: int, target_cell_positions: Array[Vector2]) -> void:
	var left_x: float = padding.x
	var cursor_y: float = padding.y
	
	for i: int in total_entries:
		var entry: VirtualScrollEntry = entries[i]
		target_cell_positions[i] = Vector2(left_x, cursor_y)
		cursor_y += entry.cell_size.y + item_spacing.y

## Berechnet die Positionen für ein horizontales Layout entlang der X-Achse.[br][br]
## [i]Calculates positions for a horizontal layout along the X axis.[/i]
func _recalculate_layout_position_horizontal(total_entries: int, target_cell_positions: Array[Vector2]) -> void:
	var cursor_x: float = padding.x
	var left_y: float = padding.y
	
	for i: int in total_entries:
		var entry: VirtualScrollEntry = entries[i]
		target_cell_positions[i] = Vector2(cursor_x, left_y)
		cursor_x += entry.cell_size.x + item_spacing.x

## Berechnet die Positionen für ein Rasterlayout ([member GridType][b].GRID[/b]) mit oder ohne einheitliche Zellen.[br][br]
## [i]Calculates positions for a grid layout ([member GridType][b].GRID[/b]) with or without uniform cells.[/i]
func _recalculate_layout_position_grid(total_entries: int, target_cell_positions: Array[Vector2]) -> void:
	var dims: Vector2i = _resolve_grid_dimensions(total_entries)
	var eff_cols: int = maxi(1, dims.x)
	var eff_rows: int = maxi(1, dims.y)
	var max_items: int = mini(total_entries, eff_cols * eff_rows)
	
	var row_top: Array[float] = []
	row_top.resize(eff_rows)
	
	if uniform_grid_cells:
		var col_left: Array[float] = []
		col_left.resize(eff_cols)
		
		var acc_x: float = padding.x
		for c: int in eff_cols:
			col_left[c] = acc_x
			var max_col_w: float = 0.0
			for r: int in eff_rows:
				var idx: int = r * eff_cols + c
				if idx < max_items:
					var cell_w: float = entries[idx].cell_size.x
					if cell_w > max_col_w:
						max_col_w = cell_w
			acc_x += max_col_w + item_spacing.x
		
		var acc_y: float = padding.y
		for r: int in eff_rows:
			row_top[r] = acc_y
			var max_row_h: float = 0.0
			for c: int in eff_cols:
				var idx_r: int = r * eff_cols + c
				if idx_r < max_items:
					var cell_h: float = entries[idx_r].cell_size.y
					if cell_h > max_row_h:
						max_row_h = cell_h
			acc_y += max_row_h + item_spacing.y
		
		for i: int in max_items:
			var col_idx: int = i % eff_cols
			@warning_ignore("integer_division")
			var row_idx: int = i / eff_cols
			target_cell_positions[i] = Vector2(col_left[col_idx], row_top[row_idx])
	else:
		var row_next_x: Array[float] = []
		row_next_x.resize(eff_rows)
		for r: int in eff_rows:
			row_next_x[r] = padding.x
		
		var acc_y_non_uniform: float = padding.y
		for r: int in eff_rows:
			row_top[r] = acc_y_non_uniform
			var max_h_in_row: float = 0.0
			var start_idx: int = r * eff_cols
			var end_idx: int = mini(start_idx + eff_cols, max_items)
			var k: int = start_idx
			while k < end_idx:
				var h_val: float = entries[k].cell_size.y
				if h_val > max_h_in_row:
					max_h_in_row = h_val
				k += 1
			acc_y_non_uniform += max_h_in_row + item_spacing.y
		
		for i: int in max_items:
			@warning_ignore("integer_division")
			var row_idx: int = i / eff_cols
			var pos_x: float = row_next_x[row_idx]
			var pos_y: float = row_top[row_idx]
			target_cell_positions[i] = Vector2(pos_x, pos_y)
			row_next_x[row_idx] = pos_x + entries[i].cell_size.x + item_spacing.x

## Hängt nur sichtbare Elemente in den Scene-Tree ein, entfernt unsichtbare (Virtualisierung/Culling) und aktualisiert ihre Positionen.[br][br]
## [i]Adds only visible items to the scene tree, removes off-screen ones (virtualization/culling), and updates their positions.[/i]
func _update_visibility() -> void:
	var total_entries: int = entries.size()
	if total_entries <= 0:
		return
	
	if size.x <= 0.0 or size.y <= 0.0:
		for i: int in total_entries:
			var entry_hidden: VirtualScrollEntry = entries[i]
			if entry_hidden != null and entry_hidden.node != null and entry_hidden.node.is_inside_tree():
				remove_child(entry_hidden.node)
			entry_hidden.is_in_tree = false
		return
	
	var min_x: float = -cull_margin.x
	var max_x: float = size.x + cull_margin.x
	var min_y: float = -cull_margin.y
	var max_y: float = size.y + cull_margin.y
	var visible_child_index: int = 0
	var need_reorder: bool = false
	
	for i: int in total_entries:
		var entry: VirtualScrollEntry = entries[i]
		var ctrl: Control = entry.node
		if ctrl == null:
			continue
		
		var item_pos: Vector2 = entry.item_position + scroll_pos
		var item_sz: Vector2 = entry.item_size
		
		var is_vis: bool = (
			item_pos.x + item_sz.x >= min_x
			and item_pos.x <= max_x
			and item_pos.y + item_sz.y >= min_y
			and item_pos.y <= max_y
		)
		
		if is_vis:
			if not entry.is_in_tree:
				if dragged_entry == null or dragged_entry != entry:
					add_child(ctrl)
				else:
					dragged_entry.node.visible = true
				entry.is_in_tree = true
				need_reorder = true
			ctrl.position = item_pos
			if need_reorder:
				move_child(ctrl, visible_child_index)
				need_reorder = false
			visible_child_index += 1
		else:
			if entry.is_in_tree:
				if dragged_entry == null or dragged_entry != entry:
					remove_child(ctrl)
				else:
					dragged_entry.node.visible = false
				entry.is_in_tree = false
	if background_texture != null:
		queue_redraw()

#endregion

#region Scrolling & Inertia

## Führt einen Trägheitsschritt (Inertia) inklusive Dämpfung und Grenzprüfung aus.[br][br]
## [i]Advances momentum scrolling (inertia) by one step including damping and boundary checks.[/i]
func _step_inertia(delta: float) -> void:
	if not inertia_enabled or is_mouse_down or is_touch_down:
		return
	if scroll_velocity.length_squared() <= 0.01:
		return
	
	var prev_pos: Vector2 = scroll_pos
	var next_pos: Vector2 = _apply_scroll_delta(scroll_pos, scroll_velocity * delta)
	if clamp_scroll:
		next_pos = _clamp_scroll_pos(next_pos)
		if is_equal_approx(next_pos.x, prev_pos.x):
			scroll_velocity.x = 0.0
		if is_equal_approx(next_pos.y, prev_pos.y):
			scroll_velocity.y = 0.0
	scroll_pos = next_pos
	var damping: float = exp(-maxf(0.0, scroll_friction) * delta)
	scroll_velocity *= damping
	if scroll_velocity.length_squared() <= 0.01:
		scroll_velocity = Vector2.ZERO
	_mark_positions_as_dirty()

## Filtert [param raw_delta] anhand von [member grid_type] auf erlaubte Achsen und addiert es auf [param base_scroll_pos].[br][br]
## [i]Filters [param raw_delta] to allowed axes based on [member grid_type] and adds it to [param base_scroll_pos].[/i]
func _apply_scroll_delta(base_scroll_pos: Vector2, raw_delta: Vector2) -> Vector2:
	var filtered_delta: Vector2 = raw_delta
	
	match grid_type:
		GridType.VERTICAL:
			filtered_delta.x = 0.0
		GridType.HORIZONTAL:
			filtered_delta.y = 0.0
	
	return base_scroll_pos + filtered_delta

## Berechnet die minimalen und maximalen Scroll-Positionen aus Elementgrenzen, [member padding] und [member scroll_margin].[br][br]
## [i]Computes minimum and maximum scroll positions from item bounds, [member padding], and [member scroll_margin].[/i]
func _update_scroll_bounds() -> void:
	scroll_min_pos = Vector2.ZERO
	scroll_max_pos = Vector2.ZERO
	
	var total_entries: int = entries.size()
	
	if total_entries <= 0:
		return
	
	var has_valid_item: bool = false
	var edge_left: float = 0.0
	var edge_top: float = 0.0
	var edge_right: float = 0.0
	var edge_bottom: float = 0.0
	
	for i: int in total_entries:
		var entry: VirtualScrollEntry = entries[i]
		if entry == null or entry.node == null:
			continue
		if entry.item_size.x <= 0.0 and entry.item_size.y <= 0.0:
			continue
		
		var left: float = entry.item_position.x
		var top: float = entry.item_position.y
		var right: float = left + entry.item_size.x
		var bottom: float = top + entry.item_size.y
		
		if not has_valid_item:
			edge_left = left
			edge_top = top
			edge_right = right
			edge_bottom = bottom
			has_valid_item = true
		else:
			if left < edge_left:
				edge_left = left
			if top < edge_top:
				edge_top = top
			if right > edge_right:
				edge_right = right
			if bottom > edge_bottom:
				edge_bottom = bottom
	
	if not has_valid_item:
		return
	
	var max_x: float = -edge_left + scroll_margin.x + padding.x
	var max_y: float = -edge_top + scroll_margin.y + padding.y
	
	var min_allowed_x: float = size.x - edge_right - scroll_margin.z - padding.z
	var min_allowed_y: float = size.y - edge_bottom - scroll_margin.w - padding.w
	
	scroll_max_pos = Vector2(max_x, max_y)
	scroll_min_pos = Vector2(minf(max_x, min_allowed_x), minf(max_y, min_allowed_y))

## Begrenzt [param pos] auf [member scroll_min_pos] und [member scroll_max_pos], wenn [member clamp_scroll] aktiv ist.[br][br]
## [i]Clamps [param pos] to [member scroll_min_pos] and [member scroll_max_pos] when [member clamp_scroll] is enabled.[/i]
func _clamp_scroll_pos(pos: Vector2) -> Vector2:
	if not clamp_scroll:
		return pos
	
	var result: Vector2 = Vector2(
		clampf(pos.x, scroll_min_pos.x, scroll_max_pos.x),
		clampf(pos.y, scroll_min_pos.y, scroll_max_pos.y)
	)
	
	return result

#endregion

#region Handle Helpers

## Verarbeitet Mausbewegungen für Dead-Zone-Prüfung, Scroll-Versatz und Geschwindigkeitsmessung.[br][br]
## [i]Processes mouse motion for dead-zone checks, scroll offset updates, and velocity tracking.[/i]
func _handle_mouse_motion(mm: InputEventMouseMotion) -> void:
	if not is_mouse_down:
		return
	
	if (mm.button_mask & MOUSE_BUTTON_MASK_LEFT) == 0:
		is_mouse_down = false
		drag_threshold_passed = false
		wheel_scroll_offset = Vector2.ZERO
		return
	
	var drag_delta: Vector2 = mm.position - drag_start_pos
	if not drag_threshold_passed:
		if drag_delta.length_squared() < (drag_dead_zone * drag_dead_zone):
			return
		drag_threshold_passed = true
		drag_start_pos = mm.position
		drag_start_scroll_pos = scroll_pos
		wheel_scroll_offset = Vector2.ZERO
		drag_delta = Vector2.ZERO
		scroll_velocity = Vector2.ZERO
	
	_update_drag_velocity(mm.position)
	var raw_scroll_delta: Vector2 = drag_delta * scroll_factor
	var base_pos: Vector2 = drag_start_scroll_pos + wheel_scroll_offset
	scroll_pos = _apply_scroll_delta(base_pos, raw_scroll_delta)
	scroll_pos = _clamp_scroll_pos(scroll_pos)
	_mark_positions_as_dirty()
	accept_event()

## Berechnet den Scroll-Delta-Vektor für ein Mausrad-Event abhängig von [member grid_type] und Shift-Taste.[br][br]
## [i]Computes the scroll delta vector for a mouse wheel event based on [member grid_type] and the Shift key.[/i]
func _get_wheel_scroll_delta(mb: InputEventMouseButton) -> Vector2:
	var wheel_scale: float = 1.0
	if mb.factor > 0.0:
		wheel_scale = mb.factor
	
	var step: float = wheel_scale * mouse_wheel_multiplier * scroll_factor
	var delta: Vector2 = Vector2.ZERO
	
	match grid_type:
		GridType.VERTICAL:
			if mb.button_index == MOUSE_BUTTON_WHEEL_UP:
				delta.y = step
			elif mb.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				delta.y = -step
		GridType.HORIZONTAL:
			if mb.button_index == MOUSE_BUTTON_WHEEL_UP or mb.button_index == MOUSE_BUTTON_WHEEL_LEFT:
				delta.x = step
			elif mb.button_index == MOUSE_BUTTON_WHEEL_DOWN or mb.button_index == MOUSE_BUTTON_WHEEL_RIGHT:
				delta.x = -step
		GridType.GRID:
			if mb.shift_pressed:
				if mb.button_index == MOUSE_BUTTON_WHEEL_UP:
					delta.x = step
				elif mb.button_index == MOUSE_BUTTON_WHEEL_DOWN:
					delta.x = -step
				elif mb.button_index == MOUSE_BUTTON_WHEEL_LEFT:
					delta.y = step
				elif mb.button_index == MOUSE_BUTTON_WHEEL_RIGHT:
					delta.y = -step
			else:
				if mb.button_index == MOUSE_BUTTON_WHEEL_UP:
					delta.y = step
				elif mb.button_index == MOUSE_BUTTON_WHEEL_DOWN:
					delta.y = -step
				elif mb.button_index == MOUSE_BUTTON_WHEEL_LEFT:
					delta.x = step
				elif mb.button_index == MOUSE_BUTTON_WHEEL_RIGHT:
					delta.x = -step
	
	return delta

## Verarbeitet Beginn und Ende von Touch-Berührungen für das aktive Touch-Index-Tracking.[br][br]
## [i]Handles touch press and release events for active touch index tracking.[/i]
func _handle_screen_touch(st: InputEventScreenTouch) -> void:
	if st.pressed:
		if not is_touch_down:
			is_touch_down = true
			active_touch_index = st.index
			touch_drag_threshold_passed = false
			touch_drag_start_pos = st.position
			touch_drag_start_scroll_pos = scroll_pos
			wheel_scroll_offset = Vector2.ZERO
			dragged_entry = _get_dragged_virtual_scroll_enttry(get_viewport().gui_get_hovered_control())
			accept_event()
	else:
		if is_touch_down and st.index == active_touch_index:
			is_touch_down = false
			touch_drag_threshold_passed = false
			active_touch_index = -1
			_finish_pointer_drag()
			accept_event()

## Verarbeitet Touch-Wischbewegungen inklusive Touch-Dead-Zone und Scroll-Aktualisierung.[br][br]
## [i]Handles touch drag movements including touch dead zone and scroll updates.[/i]
func _handle_screen_drag(sd: InputEventScreenDrag) -> void:
	if not is_touch_down or sd.index != active_touch_index:
		return
	
	var drag_delta: Vector2 = sd.position - touch_drag_start_pos
	if not touch_drag_threshold_passed:
		if drag_delta.length_squared() < (touch_drag_dead_zone * touch_drag_dead_zone):
			return
		touch_drag_threshold_passed = true
		touch_drag_start_pos = sd.position
		touch_drag_start_scroll_pos = scroll_pos
		wheel_scroll_offset = Vector2.ZERO
		drag_delta = Vector2.ZERO
	
	_update_drag_velocity(sd.position)
	var raw_scroll_delta: Vector2 = drag_delta * scroll_factor
	var base_pos: Vector2 = touch_drag_start_scroll_pos + wheel_scroll_offset
	scroll_pos = _apply_scroll_delta(base_pos, raw_scroll_delta)
	scroll_pos = _clamp_scroll_pos(scroll_pos)
	_mark_positions_as_dirty()
	accept_event()

## Schließt einen Zeiger-Drag ab, prüft das Trägheits-Zeitfenster und räumt gezogene Einträge auf.[br][br]
## [i]Finalizes a pointer drag, checks the inertia release window, and cleans up dragged entries.[/i]
func _finish_pointer_drag() -> void:
	wheel_scroll_offset = Vector2.ZERO
	
	if inertia_enabled and last_drag_time_usec > 0:
		var elapsed_since_move: float = float(Time.get_ticks_usec() - last_drag_time_usec) * 0.000001
		if elapsed_since_move > maxf(0.0, inertia_release_window):
			scroll_velocity = Vector2.ZERO
	
	if dragged_entry != null:
		if not dragged_entry.is_in_tree and dragged_entry.node != null:
			if dragged_entry.node.is_inside_tree():
				dragged_entry.node.visible = true
				remove_child(dragged_entry.node)
		dragged_entry = null
		_mark_positions_as_dirty()

## Aktualisiert die geglättete Scroll-Geschwindigkeit anhand der jüngsten Zeigerbewegung.[br][br]
## [i]Updates the smoothed scroll velocity based on recent pointer movement.[/i]
func _update_drag_velocity(current_pos: Vector2) -> void:
	if not inertia_enabled:
		scroll_velocity = Vector2.ZERO
		return
	
	var now_usec: int = Time.get_ticks_usec()
	if last_drag_time_usec > 0:
		var dt: float = float(now_usec - last_drag_time_usec) * 0.000001
		if dt > 0.0001:
			var pos_delta: Vector2 = current_pos - last_drag_pos
			var applied_delta: Vector2 = _apply_scroll_delta(Vector2.ZERO, pos_delta)
			var instant_vel: Vector2 = applied_delta / dt
			scroll_velocity = scroll_velocity.lerp(instant_vel, clampf(dt * 20.0, 0.0, 1.0))
	last_drag_pos = current_pos
	last_drag_time_usec = now_usec

## Sucht den zugehörigen [VirtualScrollEntry] für ein getroffenes Kind-[Control] innerhalb dieses Containers.[br][br]
## [i]Finds the matching [VirtualScrollEntry] for a hit child [Control] inside this container.[/i]
func _get_dragged_virtual_scroll_enttry(ctrl: Control) -> VirtualScrollEntry:
	if ctrl == null or ctrl == self:
		return null
	
	var current: Node = ctrl
	var parent: Node = current.get_parent()
	
	while parent != null and parent != self:
		current = parent
		parent = current.get_parent()
	
	if parent != self:
		return null
	
	var target_ctrl: Control = current as Control
	if target_ctrl == null:
		return null
	
	var total_entries: int = entries.size()
	for i: int in total_entries:
		var entry: VirtualScrollEntry = entries[i]
		if entry != null and entry.node == target_ctrl:
			return entry
	
	return null

#endregion
