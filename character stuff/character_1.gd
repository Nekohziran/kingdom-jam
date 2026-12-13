extends CharacterBody2D
class_name Player
@export var coyote_time:= 2.0
var coyote_timer := 0.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var bullet_scene = preload("res://scenes/bullet.tscn")


const SPEED = 300.0
const JUMP_VELOCITY = -480.0
var is_crouching = false

var last_direction

func _ready():
	Gamemanager.player = self
	

	

func _physics_process(delta: float) -> void:
	process_movement()
	move_and_slide()
	if not is_on_floor():
		velocity += get_gravity() * delta
		coyote_timer-=delta
	else:
		coyote_timer = coyote_time

	if Input.is_action_just_released("jump") and velocity.y < 0:
		velocity.y = JUMP_VELOCITY / 4

	  # Handle jump.
	if Input.is_action_just_pressed("jump") and coyote_timer > 0.0:
		velocity.y = JUMP_VELOCITY
		coyote_timer = 0.0
		
	if Input.is_action_just_pressed("shoot"):
		shoot()
		
	if Input.is_action_pressed("crouch"):
		animated_sprite_2d.play("crouch")
		$CollisionShape2D.shape.size.y= 110
		$CollisionShape2D.position.y= 64
		$AnimatedSprite2D.scale =Vector2(0.45,0.45)
	else:
			$AnimatedSprite2D.scale =Vector2(0.56,0.56)
			$CollisionShape2D.shape.size.y= 219
			$CollisionShape2D.position.y= 17
		

func shoot():
	var bullet = bullet_scene.instantiate()
	bullet.position = position
	
	bullet.bullet_direction = (position - get_global_mouse_position()).normalized()
	get_parent().add_child(bullet)
	pass
	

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
	
