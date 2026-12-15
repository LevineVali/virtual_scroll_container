@tool
extends EditorPlugin

const INSPECTOR_PLUGIN_FILENAME: String = "virtual_scroll_container_inspector_plugin.gd"

var _inspector_plugin: EditorInspectorPlugin

func _enter_tree() -> void:
	var script_res: Script = get_script() as Script
	if script_res == null or script_res.resource_path.is_empty():
		push_error("Konnte den Plugin-Pfad nicht ermitteln; InspectorPlugin wurde nicht geladen.")
		push_error("Failed to resolve plugin script path; InspectorPlugin was not loaded.")
		return
	
	var base_dir: String = script_res.resource_path.get_base_dir()
	var inspector_script_path: String = base_dir.path_join(INSPECTOR_PLUGIN_FILENAME)
	var inspector_script: Script = load(inspector_script_path) as Script
	
	if inspector_script == null:
		push_error("InspectorPlugin-Skript konnte unter '%s' nicht geladen werden." % inspector_script_path)
		push_error("Failed to load InspectorPlugin script at '%s'." % inspector_script_path)
		return
	
	_inspector_plugin = inspector_script.new() as EditorInspectorPlugin
	if _inspector_plugin != null:
		add_inspector_plugin(_inspector_plugin)

func _exit_tree() -> void:
	if _inspector_plugin != null:
		remove_inspector_plugin(_inspector_plugin)
		_inspector_plugin = null
