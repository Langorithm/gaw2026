extends Node

# Reference to a transition scene if you make one,
# otherwise we just jump scenes
func switch_scene(path: String):
	# Call this from any script: SceneManager.switch_scene("res://ui/main_menu.tscn")
	if FileAccess.file_exists(path):
		get_tree().change_scene_to_file(path)
	else:
		push_error("Scene path does not exist: " + path)


func reload_level():
	get_tree().reload_current_scene()


func quit_game():
	get_tree().quit()
