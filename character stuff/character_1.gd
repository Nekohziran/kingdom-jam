extends CharacterBody2D
class_name Player

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var last_direction

func _ready():
	Gamemanager.player= self
	

	

func _physics_process(delta: float) -> void:
	process_movement()
	move_and_slide()

func process_movement() -> void:
	var direction := Input.get_axis("left", "right")
	
	velocity = direction *  SPEED

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	
func play_animation(dir: Vector2) -> void:
	if dir.x > 0:
		animated_sprite_2d.play("running")
	
func die():
	Gamemanager.respawn_player()
