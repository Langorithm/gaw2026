class_name Player
extends CharacterBody2D

@export var speed = 300.0
@export var bullet_scene: PackedScene
@export var fire_cooldown_secs = 0.2
@export var max_hp = 4

var fire_timer = 0.0
var spell_buffer = []
var is_chanting = false
var _current_hp = max_hp

@onready var sprite := %AnimatedSprite2D


func _physics_process(delta):
	if _current_hp <= 0:
		return
	var move_input = Input.get_vector("move_left", "move_right", "move_up", "move_down")

	if move_input != Vector2.ZERO and sprite.animation != "move":
		sprite.play('move')

	if move_input == Vector2.ZERO and sprite.animation != "idle":
		sprite.play('idle')

	if move_input.x < 0:
		sprite.flip_h = true
	elif move_input.x > 0:
		sprite.flip_h = false

	velocity = move_input * speed
	move_and_slide()

	# 2. Fire/Cast MODE SWITCH
	if Input.is_action_pressed("cast"):
		is_chanting = true
		handle_spell_input()
	else:
		if is_chanting:
			cast_spell()
		is_chanting = false
		handle_basic_fire(delta)


func handle_basic_fire(delta):
	fire_timer -= delta

	var fire_dir = Vector2.ZERO
	if Input.is_action_pressed("fire_up"):
		fire_dir = Vector2.UP
	elif Input.is_action_pressed("fire_down"):
		fire_dir = Vector2.DOWN
	elif Input.is_action_pressed("fire_left"):
		fire_dir = Vector2.LEFT
	elif Input.is_action_pressed("fire_right"):
		fire_dir = Vector2.RIGHT

	if fire_dir != Vector2.ZERO and fire_timer <= 0:
		shoot(fire_dir)
		fire_timer = fire_cooldown_secs


func shoot(dir):
	var b: Bullet = bullet_scene.instantiate()
	get_parent().add_child(b)
	b.collision_mask &= 0b10
	b.position = self.position + dir * 60 # Spawn a bit away from the player
	b.direction = dir


func handle_spell_input():
	if Input.is_action_just_pressed("fire_up"):
		spell_buffer.append("U")
	if Input.is_action_just_pressed("fire_down"):
		spell_buffer.append("D")
	if Input.is_action_just_pressed("fire_left"):
		spell_buffer.append("L")
	if Input.is_action_just_pressed("fire_right"):
		spell_buffer.append("R")


func cast_spell():
	print("Attempting to cast: ", spell_buffer)
	spell_buffer.clear()


func take_damage(amount):
	if _current_hp <= 0:
		return
	_current_hp -= amount
	_play_hit_effect()
	print("Player HP: ", _current_hp, "/", max_hp)
	if _current_hp <= 0:
		die()


func die():
	Events.player_died.emit()
	sprite.play('die')


func _play_hit_effect():
	var t = get_tree().create_tween()
	t.tween_property(sprite, 'modulate', Color(10, 10, 10), 0.1)
	t.tween_property(sprite, 'modulate', Color.WHITE, 0.1)
