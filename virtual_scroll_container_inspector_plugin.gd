@tool
extends EditorInspectorPlugin

const BG_DETAIL_PROPS: Array[String] = [
	"background_tint",
	"background_offset",
	"background_margin",
	"background_scale",
	"background_scroll_factor",
	"background_depth"
]

var _pending_refresh: bool = false

func _can_handle(object: Object) -> bool:
	return object is VirtualScrollContainer

func _parse_begin(object: Object) -> void:
	if not (object is VirtualScrollContainer):
		return
	var inspector: EditorInspector = EditorInterface.get_inspector()
	if inspector != null and not inspector.property_edited.is_connected(_on_property_edited):
		inspector.property_edited.connect(_on_property_edited)

func _on_property_edited(_property: StringName) -> void:
	if _pending_refresh:
		return
	var inspector: EditorInspector = EditorInterface.get_inspector()
	if inspector == null:
		return
	var edited_object: Object = inspector.get_edited_object()
	if edited_object is VirtualScrollContainer:
		_pending_refresh = true
		call_deferred("_refresh_inspector", edited_object)

func _refresh_inspector(target: Object) -> void:
	_pending_refresh = false
	var inspector: EditorInspector = EditorInterface.get_inspector()
	if inspector == null or inspector.get_edited_object() != target:
		return
	inspector.edit(null)
	inspector.edit(target)

func _parse_property(object: Object, _type: Variant.Type,
	name: String, _hint_type: PropertyHint, _hint_string: String,
	_usage_flags: int, _wide: bool) -> bool:
	var container: VirtualScrollContainer = object as VirtualScrollContainer
	if container == null:
		return false
	
	# Grid-Felder nur anzeigen, wenn grid_tpye == GRID
	# uniform_grid_cells bleibt immer sichtbar
	if name in ["grid_dimension_mode", "columns", "rows"]:
		if container.grid_type != VirtualScrollContainer.GridType.GRID:
			return true
	
	# Innerhalb von GRID nur Columns oder Rows je nach Modus anzeigen
	if name == "columns" and container.grid_dimension_mode != VirtualScrollContainer.GridDimensionMode.FIXED_COLUMNS:
		return true
	if name == "rows" and container.grid_dimension_mode != VirtualScrollContainer.GridDimensionMode.FIXED_ROWS:
		return true
	
	# Item-Größe nur bei aktivem Override anzeigen
	if name == "item_size" and not container.override_item_size:
		return true
	
	# Scroll-Margin nur bei aktivem Clamping anzeigen
	if name == "scroll_margin" and not container.clamp_scroll:
		return true
	
	# Trägheit-Parameter nut bei aktivierter Inertia anzeigen
	if name in ["scroll_friction", "inertia_release_window"] and not container.inertia_enabled:
		return true
	
	# Hintergrund-Parameter nur anzeigen, wenn eine Textur zugewiesen ist
	if name in BG_DETAIL_PROPS:
		if container.background_texture == null:
			return true
	
	return false

func _create_subgroup_header(title: String, folded: bool, on_toggled: Callable) -> Control:
	var panel := PanelContainer.new()
	var editor_theme := EditorInterface.get_editor_theme()
	if editor_theme != null:
		var sb := StyleBoxFlat.new()
		sb.bg_color = editor_theme.get_color("dark_color_2", "Editor").lightened(0.08)
		sb.set_corner_radius_all(4)
		sb.content_margin_left = 8
		sb.content_margin_right = 8
		sb.content_margin_top = 4
		sb.content_margin_bottom = 4
		panel.add_theme_stylebox_override("panel", sb)
	
	var btn := Button.new()
	btn.text = ("▸ " if folded else "▾ ") + title
	btn.toggle_mode = true
	btn.button_pressed = folded
	btn.flat = true
	btn.alignment = HORIZONTAL_ALIGNMENT_LEFT
	if editor_theme != null:
		btn.add_theme_font_size_override("font_size", editor_theme.get_font_size("bold_size", "EditorFonts"))
		btn.add_theme_color_override("font_color", editor_theme.get_color("font_color", "Editor"))
		btn.add_theme_color_override("font_hover_color", editor_theme.get_color("accent_color", "Editor"))
	
	btn.toggled.connect(func(is_folded: bool) -> void:
		btn.text = ("▸ " if is_folded else "▾ ") + title
		on_toggled.call(is_folded)
	)
	
	panel.add_child(btn)
	return panel
