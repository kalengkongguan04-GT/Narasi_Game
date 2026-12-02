class_name Act1Progress
extends RefCounted


static func is_dialogic_idle() -> bool:
	return (
		not AnimasiUi.is_transitioning
		and Dialogic.current_timeline == null
		and not Dialogic.Animations.is_animating()
		and not Dialogic.Styles.has_active_layout_node()
	)


static func cek_ketukan() -> void:
	var kerja := bool(Dialogic.VAR.get_variable("sudah_ruang_kerja", false))
	var tamu := bool(Dialogic.VAR.get_variable("sudah_ruang_tamu", false))
	print("cek_ketukan | sudah_ruang_kerja=%s | sudah_ruang_tamu=%s" % [str(kerja), str(tamu)])
