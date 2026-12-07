extends Node3D

@onready var intro_label = $CanvasLayer/introlabel

func _ready():
	await get_tree().create_timer(5.0).timeout
	intro_label.visible = false
	



func _on_restart_button_pressed():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	get_tree().reload_current_scene()
