class_name Room
extends Area2D

# @onready var enemies = $Enemies
# @onready var doors = $Doors
var enemies: Array[Enemy]

var is_cleared: bool = false


func _ready():
	body_entered.connect(_on_body_entered)
	await get_tree().create_timer(.05).timeout # Wait a frame to ensure everything is loaded before we search for enemies
	_store_enemies()
# enemies.assign(find_children("*", "Enemy", true, false))


func _store_enemies():
	print('storing enemies')
	print(get_overlapping_bodies())
	enemies.assign(
		get_overlapping_bodies(),
	)
	for e in enemies:
		print('e')
		e.process_mode = Node.PROCESS_MODE_DISABLED


func _on_body_entered(body: PhysicsBody2D):
	if body.is_in_group("Player"):
		# Lock the camera to this room immediately
		var cam = body.get_node_or_null("Camera2D")
		if cam:
			cam.lock(global_position)
		for e in enemies:
			_enable_enemy(e)

	# Only lock doors if there are enemies left
	if not is_cleared:
		_set_doors(true)


func _enable_enemy(enemy: Enemy) -> void:
	var t = create_tween()
	t.tween_property(enemy, "modulate", Color(1, 1, 1, 1), 1.3).from(Color(0, 0, 0, .9))
	await t.finished
	enemy.process_mode = Node.PROCESS_MODE_INHERIT
	enemy.tree_exiting.connect(func(): enemies.erase(enemy))

# func _on_body_exited(body):
# 	if body.is_in_group("Player"):
# 		# Only release the camera once the player actually leaves the Area2D
# 		var cam = body.get_node_or_null("Camera2D")
# 		if cam:
# 			cam.unlock()


func _process(_delta):
	# Door logic only: check if we just finished the fight
	if not is_cleared and enemies.size() == 0:
		is_cleared = true
		_set_doors(false)


func _set_doors(should_lock: bool):
	pass
	# doors.visible = should_lock
	# for door in doors.get_children():
	# 	# Using set_deferred to avoid physics errors during collision changes
	# 	door.get_node("CollisionShape2D").set_deferred("disabled", !should_lock)
