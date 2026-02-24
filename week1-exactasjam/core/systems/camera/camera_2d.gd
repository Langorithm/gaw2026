extends Camera2D

var room_target: Vector2 = Vector2.INF # null means "Overworld Mode"

# func _ready():
# 	top_level = true


func _process(_delta: float) -> void:
	if room_target != Vector2.INF:
		global_position = room_target


func lock(pos: Vector2):
	position_smoothing_enabled = false
	var t = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUAD)
	t.tween_property(self, "global_position", pos, 0.6)
	await t.finished
	room_target = pos


func unlock():
	position_smoothing_enabled = true
	var t = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_QUAD)
	t.tween_property(self, "position", Vector2.ZERO, 0.6)
	room_target = Vector2.INF
	# await t.finished
	# top_level = false
