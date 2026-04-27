@tool
extends EditorPlugin

var panel: VBoxContainer
var tree: Tree
var current_code_edit: CodeEdit

func _enter_tree():
	panel = VBoxContainer.new()
	panel.name = "Regions"
	
	tree = Tree.new()
	tree.size_flags_vertical = Control.SIZE_EXPAND_FILL
	tree.columns = 1
	tree.hide_root = true
	tree.connect("item_selected", Callable(self, "_on_item_selected"))
	
	panel.add_child(tree)
	add_control_to_dock(DOCK_SLOT_LEFT_UR, panel)

	# Track file changes.
	var script_editor = get_editor_interface().get_script_editor()
	script_editor.connect("editor_script_changed", Callable(self, "_on_script_changed"))
	
	# Scan on first launch
	_on_script_changed(script_editor.get_current_script())

func _exit_tree():
	remove_control_from_docks(panel)
	if panel:
		panel.queue_free()

func _on_script_changed(_script: Script):
	var script_editor = get_editor_interface().get_script_editor()
	var current_editor_base = script_editor.get_current_editor()
	
	if current_editor_base:
		var code_edit = current_editor_base.get_base_editor()
		
		if current_code_edit and is_instance_valid(current_code_edit):
			if current_code_edit.text_changed.is_connected(_on_text_changed):
				current_code_edit.text_changed.disconnect(_on_text_changed)
		
		current_code_edit = code_edit
		
		# Update the list every time the text changes
		if not current_code_edit.text_changed.is_connected(_on_text_changed):
			current_code_edit.text_changed.connect(_on_text_changed)
		
		_parse_regions(current_code_edit.text)
	else:
		tree.clear()

func _on_text_changed():
	if current_code_edit:
		_parse_regions(current_code_edit.text)

func _parse_regions(code: String):

	tree.clear()
	var root = tree.create_item()
	
	var lines = code.split("\n")
	for i in range(lines.size()):
		var line = lines[i].strip_edges()
		
		if line.begins_with("#region"):
			var region_name = line.replace("#region", "").strip_edges()
			if region_name == "": 
				region_name = "Unnamed Region - Line: " + str(i + 1)
			
			var item = tree.create_item(root)
			item.set_text(0, region_name)
			item.set_metadata(0, i)

func _on_item_selected():
	var item = tree.get_selected()
	if not item or not current_code_edit:
		return

	var line_number = item.get_metadata(0)
	
	current_code_edit.set_caret_line(line_number)
	if current_code_edit.is_line_folded(line_number):
		current_code_edit.unfold_line(line_number)
	
	current_code_edit.center_viewport_to_caret()
	current_code_edit.grab_focus()
