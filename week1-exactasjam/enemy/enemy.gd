class_name Enemy
extends CharacterBody2D

@export var health: int = 3
@export var active_behaviour: EnemyBehaviour

@onready var anim_player = %AnimationPlayer
@onready var sprite = %AnimatedSprite2D
@onready var attack_area: Area2D = %AttackArea
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
var is_dead: bool = false
var target: Node2D = null


func _ready():
	target = get_tree().get_first_node_in_group("Player")
	add_to_group("Enemies")
	if active_behaviour:
		active_behaviour = active_behaviour.duplicate()
		sprite.play()


func _physics_process(delta):
	if is_dead:
		return # Stop all logic if dead

	if active_behaviour:
		active_behaviour.execute(self, delta)

		# 1. Flip Sprite based on movement
		if velocity.x != 0:
			# sprite.flip_h = velocity.x < 0
			var x = abs(sprite.scale.x)
			sprite.scale.x = -x if velocity.x < 0 else x

		# 2. Sync Animation
		var anim_to_play = active_behaviour.get_animation_name()
		if anim_player.has_animation(anim_to_play):
			if anim_player.current_animation != anim_to_play:
				anim_player.play(anim_to_play)
		else:
			push_warning("Animation '%s' not found in '%s'" % [anim_to_play, name])


func take_damage(amount: int):
	if is_dead:
		return

	health -= amount
	_play_hit_effect()

	if health <= 0:
		die()


func die():
	is_dead = true
	velocity = Vector2.ZERO # Stop moving

	# Disable collisions so the player doesn't bump into a corpse
	$CollisionShape2D.set_deferred("disabled", true)

	if anim_player.has_animation("die"):
		anim_player.play("die")
		await anim_player.animation_finished
		var t := create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		t.tween_property(self, "modulate:a", 0, 0.7)
		t.tween_callback(queue_free)


func _play_hit_effect() -> void:
	# Simple visual feedback for the Jam
	modulate = Color(10, 10, 10)
	var timer = get_tree().create_timer(0.1)
	await timer.timeout
	modulate = Color.WHITE


func trigger_behavior_method(method_name: String):
	if active_behaviour:
		if active_behaviour.has_method(method_name):
			active_behaviour.call(method_name, self)
		else:
			push_warning("Method '%s' not found in active behaviour of '%s'" % [method_name, name])
	else:
		push_warning("No active behaviour assigned to '%s'" % name)
