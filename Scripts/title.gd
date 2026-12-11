extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	GameManager.bg_music_play("res://Audio/shoveling_beat.ogg")
	GameManager.change_scene("res://Scenes/game.tscn")
