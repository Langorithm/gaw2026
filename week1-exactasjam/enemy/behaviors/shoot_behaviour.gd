extends EnemyBehaviour

class_name ShootBehaviour

@export var bullet_scene: PackedScene
@export var fire_rate: float = 1.5
var is_cooling_down: bool = false


func execute(actor: Enemy, _delta: float) -> void:
	var player = actor.get_tree().get_first_node_in_group("player")

	if player and not is_cooling_down:
		_shoot(actor, player.global_position)
		_start_cooldown(actor)


func _shoot(actor: CharacterBody2D, target_pos: Vector2) -> void:
	if not bullet_scene:
		return

	var bullet = bullet_scene.instantiate()
	actor.get_tree().current_scene.add_child(bullet)
	bullet.global_position = actor.global_position
	bullet.direction = (target_pos - actor.global_position).normalized()


func _start_cooldown(actor: CharacterBody2D):
	is_cooling_down = true

	await actor.get_tree().create_timer(fire_rate).timeout
	is_cooling_down = false
