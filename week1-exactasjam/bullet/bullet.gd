class_name Bullet
extends Area2D

@export var speed = 500.0
var direction = Vector2.ZERO

@onready var screen_notifier = $VisibleOnScreenNotifier2D


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	screen_notifier.screen_exited.connect(_on_screen_exit)


func _physics_process(delta):
	# Move in the assigned direction
	position += direction * speed * delta


func _on_body_entered(body):
	if body.has_method("take_damage"):
		body.take_damage(1)
		queue_free()

	# Destroy when hitting walls
	if body is TileMap:
		queue_free()


func _on_screen_exit():
	queue_free() # Clean up memory if it misses everything
