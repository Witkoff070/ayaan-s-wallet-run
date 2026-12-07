extends CharacterBody3D

@export var speed = 2.0
@export var spot_distance = 18.0
@export var stop_distance = 2.2

var player = null
var is_alerted = false

func _ready():
	player = get_tree().get_first_node_in_group("player")
	
func _physics_process(delta):
	if player == null:
		return
		
	var distance = global_position.distance_to(player.global_position)
	
	if distance <= spot_distance:
		is_alerted = true
		
	if is_alerted and distance > stop_distance:
		var look_target = Vector3(player.global_position.x, global_position.y, player.global_position.z)
		look_at(look_target, Vector3.UP)
		var direction = (look_target - global_position).normalized()
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
		move_and_slide()
