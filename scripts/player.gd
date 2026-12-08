extends CharacterBody3D
var health: int = 100

@export var walk_speed: float = 4.7
@export var sprint_speed: float = 7.9
@export var mouse_sensitivity: float = 0.003
@onready var head: Node3D = $Head 
@onready var flashlight: SpotLight3D = $Head/Camera3D/SpotLight3D
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var health_bar: ProgressBar
func _ready() -> void:
	health_bar = get_tree().get_first_node_in_group("health_bar")
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	print("bar found: ", health_bar)
	if health_bar != null:
		health_bar.max_value = health
		health_bar.value = health
		health_bar.max_value = health
		health_bar.value = health
	
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
		head.rotate_x(event.relative.y * mouse_sensitivity)
		head.rotation.x = clamp(head.rotation.x, deg_to_rad(-85.0), deg_to_rad(85.0))
		
	if event.is_action_pressed("flashlight"):
		flashlight.visible = not flashlight.visible
		
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta
		if global_position.y < -5.0:
			get_tree().reload_current_scene()
	
	
		
	var speed: float = sprint_speed if Input.is_action_pressed("sprint") else walk_speed
	var input_dir: Vector2 = Input.get_vector("move_left" , "move_right", "move_forward" , "move_backward")
	var direction: Vector3 = (transform.basis * Vector3(input_dir.x, 0.0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, speed)
		velocity.z = move_toward(velocity.z, 0.0, speed)

	move_and_slide()
func take_damage(amount: int) -> void:
	health -= amount
	health_bar.value = health
	print("Player health: ", health)
	if health <= 0:
		get_tree().reload_current_scene()
		
	
		
