extends Node2D
## Scene tes untuk menjalankan Act 2 secara terisolasi setelah A-1 siap.


func _ready() -> void:
	var missing: Array[String] = []
	for var_name in ["babak", "hasil_turning_point"]:
		if not Dialogic.VAR.has(var_name):
			missing.append("variabel Dialogic '%s'" % var_name)
	for char_path in ["res://dialog/karakter/DarkMC.dch", "res://dialog/karakter/Tamu.dch"]:
		if not ResourceLoader.exists(char_path):
			missing.append("karakter '%s'" % char_path)

	if not missing.is_empty():
		push_warning("Tes Act 2 ditunda - syarat A-1 belum terdaftar: " + ", ".join(missing))
		return

	await Act2Manager.mulai()
	print(
		"TES ACT 2 SELESAI | babak=",
		Dialogic.VAR.get_variable("babak"),
		" | hasil_turning_point=",
		Dialogic.VAR.get_variable("hasil_turning_point")
	)
