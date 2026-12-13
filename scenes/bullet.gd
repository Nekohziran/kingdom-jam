extends Area2D
class_name Bullet
@onready var bat_2 = preload("res://enemies/bat/bat_2.gd")


#CHAT GPT i asked this to chat gpt

var speed = 500

var bullet_direction = Vector2.ZERO

func _ready():
	bullet_direction = (get_global_mouse_position()- global_position).normalized()
	look_at(get_global_mouse_position())	
	

func _physics_process(delta):
	global_position += bullet_direction * speed * delta

#til here its gpt



func _on_body_entered(body: BATT) -> void:
	bat_die()

func bat_die():
	queue_free()
