extends CharacterBody2D
class_name BATT
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var character_1: Player 

@export var speed := 150
@export var target: Node2D

func _physics_process(_delta: float) -> void:
	var direction := global_position.direction_to(target.global_position)
	velocity = direction * speed
	move_and_slide()



func _on_area_2d_body_entered(body: Player)-> void:
	die()
	spawn_back()
	


func bat_die():
	queue_free()

func spawn_back():
	global_position=Vector2(1999,219)
func die():
	Gamemanager.respawn_player()


func _on_area_2d_area_entered(area: Bullet) -> void:
	bat_die()
	pass # Replace with function body.
