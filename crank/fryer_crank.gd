extends StaticBody2D

var player : Node2D
var is_in_range : bool = false


func _ready() -> void:
	
	player = get_tree().get_first_node_in_group("player")

func _process(_delta: float) -> void:
	
	if GameManager.round_complete == true:
		player.show_pulse_animation()
	
	elif GameManager.round_complete == false:
		player.show_pulse_animation_hide()
	
	if is_in_range and Input.is_action_just_pressed("crank"):
		GameManager.next_round()

func _on_detection_area_body_entered(body: Node2D) -> void:
	
	if body == player:
		is_in_range = true
		print("in_range")


func _on_detection_area_body_exited(body: Node2D) -> void:
	
	if body == player:
		is_in_range = false
		print("exited_range")
