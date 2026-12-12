extends CharacterBody2D
class_name Player

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 300.0
const JUMP_VELOCITY = -460.0

var last_direction

func _ready():
	Gamemanager.player = self
	

	

func _physics_process(delta: float) -> void:
	process_movement()
	move_and_slide()
	if not is_on_floor():
		velocity += get_gravity() * delta

	  # Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

func process_movement() -> void:
	var direction := Input.get_axis("left", "right")
	if direction != 0:
		velocity.x = direction * SPEED
		$AnimatedSprite2D.flip_h=direction <0
		$AnimatedSprite2D.play("running")
	else:
		$AnimatedSprite2D.play("idle")
		velocity.x = move_toward(velocity.x, 0, SPEED)

	
func play_animation(dir: Vector2) -> void:
	if dir.x > 0:
		animated_sprite_2d.play("running")
	
func die():
	Gamemanager.respawn_player()
