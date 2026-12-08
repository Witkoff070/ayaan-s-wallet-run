extends CharacterBody3D

# Adjustable values in the Godot Inspector
@export var move_speed: float = 3.5
@export var attack_damage: int = 15
@export var attack_cooldown: float = 1.0

# Grabs the child Area3D named "attackzone" once the scene loads
@onready var attack_zone: Area3D = $attackzone

# Stores the player when inside the zone, plus tracks time between hits
var target_player: Node3D = null
var attack_timer: float = 0.0

func _ready() -> void:
	# Listen for bodies entering and leaving the attack area
	attack_zone.body_entered.connect(_on_body_entered)
	attack_zone.body_exited.connect(_on_body_exited)
	
func _physics_process(delta: float) -> void:
	# Count down the cooldown timer every frame
	if attack_timer > 0.0:
		attack_timer -= delta
		
	# Do nothing if no player is in range 
	if target_player == null:
		return
		
	# Get direction to player on the ground plane (ignore Y height difference)
	var to_player: Vector3 = target_player.global_position - global_position
	to_player.y = 0.0
	
	# Step toward the player and turn to face them 
	if to_player.length() > 0.1:
		velocity = to_player.normalized() * move_speed
		look_at(Vector3(target_player.global_position.x, global_position.y, target_player.global_position.z), Vector3.UP)
		move_and_slide()
		
	#  Deal damage once the cooldown reaches zero
	if to_player.length() < 3.5 and attack_timer <= 0.0:
		_attack_player()
			
func _on_body_entered(body: Node3D) -> void:
	print("entered: ", body.name)
	if body.is_in_group("player"):
		target_player = body

func _on_body_exited(body: Node3D) -> void:
	if body == target_player:
		target_player = null

func _attack_player() -> void:
	print("attacking")
	attack_timer = attack_cooldown
	await get_tree().create_timer(0.4).timeout
	if target_player != null and global_position.distance_to(target_player.global_position) < 4.0:
		if target_player.has_method("take_damage"):
			target_player.take_damage(attack_damage)
var health: int = 50

func take_damage(amount: int) -> void:
	health -= amount
	if health <= 0:
		queue_free()
