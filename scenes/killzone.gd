extends Area2D
@onready var player = Player

func _on_body_entered(_body):
	die()

func die():
	Gamemanager.respawn_player()


func _on_area_2d_4_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
