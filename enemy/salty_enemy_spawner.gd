extends Node2D

var spawn_points : Array[Marker2D]

@onready var spawn_timer: Timer = $spawn_timer
@export var enemy_scene : PackedScene

func _ready() -> void:
	spawn_points = [
		$spawnpoint_1,
		$spawnpoint_2,
		$spawnpoint_3,
		$spawnpoint_4
	]
	
	spawn_timer.start()

func _process(_delta: float) -> void:
	
	if GameManager.round_complete:
		spawn_timer.stop()
	
	elif spawn_timer.is_stopped():
		spawn_timer.start()

func spawn_enemy():
	
	spawn_timer.wait_time = randf_range(2.0, 5.0)
	
	var spawn_point = spawn_points.pick_random()
	var enemy_instantiate = enemy_scene.instantiate()
	
	get_tree().current_scene.add_child(enemy_instantiate)
	enemy_instantiate.global_position = spawn_point.global_position
	
	spawn_timer.start()


func _on_spawn_timer_timeout() -> void:
	spawn_enemy()
