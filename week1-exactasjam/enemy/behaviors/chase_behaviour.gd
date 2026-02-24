class_name ChaseBehaviour
extends EnemyBehaviour

enum State { CHASING, ATTACKING }

const STATE_ANIMATIONS = {
	State.ATTACKING: "attack",
}

@export var speed := 150.0
@export var attack_dmg := 1

var state = State.CHASING


func execute(actor: Enemy, _delta: float) -> void:
	var target = actor.target
	if target:
		var dir = (target.global_position - actor.global_position).normalized()
		actor.velocity = dir * speed
		actor.move_and_slide()
		if actor.attack_area.overlaps_body(target):
			state = State.ATTACKING
		else:
			state = State.CHASING


func get_animation_name() -> String:
	return STATE_ANIMATIONS.get(state, "idle")


func attack(actor: Enemy) -> void:
	var target = actor.target
	var actor_sprite: Node2D = actor.sprite

	var t := actor.get_tree().create_tween()
	t.set_trans(Tween.TRANS_CIRC)
	t.tween_property(
		actor_sprite,
		'global_position',
		actor_sprite.global_position.move_toward(
			target.global_position.rotated(deg_to_rad(10)),
			-40,
		),
		0.08,
	)
	t.tween_property(actor_sprite, 'global_position', target.global_position, .2)
	t.tween_callback(_deal_damage.bind(target))
	t.tween_property(actor_sprite, 'position', Vector2.ZERO, .1)


func _deal_damage(target: Node2D) -> void:
	if target and target.has_method("take_damage"):
		target.take_damage(attack_dmg)
