extends Area2D



@onready var player = Player

func _on_body_entered(_body):
	die()

func die():
	Gamemanager.respawn_player()
