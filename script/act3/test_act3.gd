extends Control
## Scene uji mandiri untuk 4 kasus percabangan Act 3 (Jalur C).

const REQUIRED_VARS := [
	"babak",
	"hasil_turning_point",
	"jawaban_istri",
	"jawaban_anak",
	"ending_akhir",
]

@onready var status_label: Label = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/StatusLabel
@onready var btn_pasrah: Button = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/BtnPasrah
@onready var btn_hakim_jujur: Button = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/BtnHakimJujurJujur
@onready var btn_hakim_campur: Button = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/BtnHakimJujurMembela
@onready var btn_hakim_membela: Button = $CenterContainer/PanelContainer/MarginContainer/VBoxContainer/BtnHakimMembelaMembela


func _ready() -> void:
	btn_pasrah.pressed.connect(_uji_kasus.bind("pasrah", "", ""))
	btn_hakim_jujur.pressed.connect(_uji_kasus.bind("hakim", "jujur", "jujur"))
	btn_hakim_campur.pressed.connect(_uji_kasus.bind("hakim", "jujur", "membela"))
	btn_hakim_membela.pressed.connect(_uji_kasus.bind("hakim", "membela", "membela"))

	var missing_items := _cek_prasyarat_project()
	if not missing_items.is_empty():
		var msg := "Tes Act 3 ditahan — belum terdaftar oleh Jalur A (A-1): %s" % ", ".join(missing_items)
		status_label.text = msg
		push_warning(msg)
		_set_buttons_disabled(true)
	else:
		status_label.text = "Prasyarat lengkap. Pilih kasus uji Act 3:"
		btn_pasrah.grab_focus()


func _cek_prasyarat_project() -> Array[String]:
	var missing: Array[String] = []
	var vars: Dictionary = ProjectSettings.get_setting("dialogic/variables", {})
	for var_name in REQUIRED_VARS:
		if not vars.has(var_name):
			missing.append("var:" + var_name)
	var chars: Dictionary = ProjectSettings.get_setting("dialogic/directories/dch_directory", {})
	if not chars.has("DarkMC"):
		missing.append("char:DarkMC")
	return missing


func _set_buttons_disabled(disabled: bool) -> void:
	btn_pasrah.disabled = disabled
	btn_hakim_jujur.disabled = disabled
	btn_hakim_campur.disabled = disabled
	btn_hakim_membela.disabled = disabled


func _uji_kasus(turning_point: String, istri: String, anak: String) -> void:
	var missing := _cek_prasyarat_project()
	if not missing.is_empty():
		var msg := "Uji dibatalkan, belum terdaftar oleh Jalur A: %s" % ", ".join(missing)
		status_label.text = msg
		push_warning(msg)
		return

	_set_buttons_disabled(true)
	Dialogic.VAR.set_variable("hasil_turning_point", turning_point)
	Dialogic.VAR.set_variable("jawaban_istri", istri)
	Dialogic.VAR.set_variable("jawaban_anak", anak)
	print("Uji Act 3 dimulai | tp=%s | istri=%s | anak=%s" % [turning_point, istri, anak])
	Act3Manager.mulai()
