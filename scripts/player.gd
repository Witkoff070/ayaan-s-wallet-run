extends CharacterBody3D

@export var walk_speed: float = 4.7
@export var sprint_speed: float = 7.9
@export var mouse_sensitivity: float = 0.003
@onready var head: Node3D = $Head 
@onready var flashlight: SpotLight3D = $Head/Camera3D/SpotLight3D
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
		head.rotate_x(event.relative.y * mouse_sensitivity)
		head.rotation.x = clamp(head.rotation.x, deg_to_rad(-85.0), deg_to_rad(85.0))
		
	if event.is_action_pressed("flashlight"):
		flashlight.visible = not flashlight.visible
		
		
		
