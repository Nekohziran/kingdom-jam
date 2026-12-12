extends CharacterBody2D
@onready var player = Player
@onready var character_1: Player = $"../character 1"
var speed=150
const SPEED = 150

func _physics_process(_delta):
	var direction=(character_1.position-position).normalized()
	velocity=direction * speed
	look_at(character_1.position)
	move_and_slide()

func process_movement() -> void:
	var direction := Input.get_axis("left", "right")
	if direction != 0:
		velocity.x = direction * SPEED
		$AnimatedSprite2D.flip_h=direction <0
		$AnimatedSprite2D.play("flying")




func _on_area_2d_body_entered(body):
	die()


func die():
	Gamemanager.respawn_player()
