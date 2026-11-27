class_name LoadMenuUI
extends CanvasLayer
## Menu Load Game. Seluruh UI dibuat lewat kode, jadi tidak perlu bikin scene baru.
## Pakai: var m := LoadMenuUI.new(); add_child(m)

signal slot_selected(slot: int)
signal closed

var _slots_box: VBoxContainer
var _back_button: Button
var _confirm: ConfirmationDialog
var _pending_delete: int = -1


func _ready() -> void:
	layer = 10   # di atas CanvasLayer main menu

	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(root)

	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.65)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.add_child(dim)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.add_child(center)

	var panel := PanelContainer.new()
	center.add_child(panel)

	var margin := MarginContainer.new()
	for side in ["left", "top", "right", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 24)
	panel.add_child(margin)

	var vbox := VBoxContainer.new()
	vbox.custom_minimum_size = Vector2(480, 0)
	vbox.add_theme_constant_override("separation", 12)
	margin.add_child(vbox)

	var title := Label.new()
	title.text = "Load Game"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vbox.add_child(title)

	_slots_box = VBoxContainer.new()
	_slots_box.add_theme_constant_override("separation", 8)
	vbox.add_child(_slots_box)

	_back_button = Button.new()
	_back_button.text = "Kembali"
	_back_button.pressed.connect(_close)
	vbox.add_child(_back_button)

	_confirm = ConfirmationDialog.new()
	_confirm.dialog_text = "Hapus save ini? Tidak bisa dikembalikan."
	_confirm.confirmed.connect(_on_delete_confirmed)
	root.add_child(_confirm)

	_refresh()


func _refresh() -> void:
	for c in _slots_box.get_children():
		c.queue_free()

	var first_focus: Control = null

	for slot in range(1, SaveManager.SLOT_COUNT + 1):
		var info := SaveManager.get_slot_info(slot)

		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 8)
		_slots_box.add_child(row)

		var load_btn := Button.new()
		load_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		load_btn.alignment = HORIZONTAL_ALIGNMENT_LEFT
		row.add_child(load_btn)

		if info["exists"]:
			load_btn.text = "Slot %d  -  %s\n%s" % [slot, info["title"], info["time"]]
			load_btn.pressed.connect(func(): slot_selected.emit(slot))

			var del_btn := Button.new()
			del_btn.text = "Hapus"
			del_btn.pressed.connect(_ask_delete.bind(slot))
			row.add_child(del_btn)

			if first_focus == null:
				first_focus = load_btn
		else:
			load_btn.text = "Slot %d  -  (Kosong)" % slot
			load_btn.disabled = true

	if first_focus != null:
		first_focus.grab_focus()
	else:
		_back_button.grab_focus()


func _ask_delete(slot: int) -> void:
	_pending_delete = slot
	_confirm.popup_centered()


func _on_delete_confirmed() -> void:
	if _pending_delete > 0:
		SaveManager.delete_slot(_pending_delete)
		_pending_delete = -1
		_refresh()


func _close() -> void:
	closed.emit()
	queue_free()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_close()
		get_viewport().set_input_as_handled()
