extends Node3D

@onready var intro_label = $CanvasLayer/introllabel

func _ready():
	await get_tree().create_timer(5.0).timeout
	intro_label.visible = false
	
