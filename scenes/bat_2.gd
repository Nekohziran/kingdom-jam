extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@export var speed := 150
@export var target: Node2D

func _physics_process(_delta: float) -> void:
	var direction := global_position.direction_to(target.global_position)
	velocity = direction * speed
	move_and_slide()



func _on_area_2d_body_entered(body):
	die()


func die():
	Gamemanager.respawn_player()
