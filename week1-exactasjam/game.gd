extends Node2D

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and OS.is_debug_build():
		get_tree().quit()
