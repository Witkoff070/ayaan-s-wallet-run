extends Area3D
signal wallet_collected
@export var bob_speed := 2.5
@export var spin_speed := 1.5
var start_y := 0.0
func _ready() -> void:
	start_y = position.y
	body_entered.connect(_on_body_entered)
func _process(delta: float) -> void:
		rotate_y(spin_speed * delta)
		position.y = start_y + sin(Time.get_ticks_msec() * 0.001 * bob_speed) * 0.08
func _on_body_entered(body: Node3D) -> void:
	if body.name == "Player" or body is CharacterBody3D:
		print("Wallet found! Head back to the road/house!")
		wallet_collected.emit()
		get_tree().current_scene.get_node("CanvasLayer/WinPanel").visible = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		queue_free()
		
		
