extends Node

var upgrades = {
	"damage": 2.0,
	"projectile_speed": 100.0,
	"health_increase": 4.0
}

var first_round_ani_played := false


var final_round_finished : bool = false
var round_complete := false

var current_round = 1
var enemy_quota = 10
var enemies_defeated := 0

var table_level

@export var base_enemy_health := 4.0
var base_enemy_spd := 250.0

var base_player_health := 10.0
var base_bullet_spd := 900.0 
var base_player_damage := 2.0

var player : CharacterBody2D
var enemy = Node2D

func _ready() -> void:
	
	enemy = get_tree().get_first_node_in_group("enemy")

func _process(delta: float) -> void:
	
	var scene = get_tree().current_scene
	
	if scene != null and scene.name == "table":
		
		if current_round == 1 and first_round_ani_played == false:
			table_level.play_round_1_ani()
		
			first_round_ani_played = true


func enemy_killed():
	
	enemies_defeated += 1
	
	if enemies_defeated >= enemy_quota:
	
		round_complete = true
	
		for enemy_node in get_tree().get_nodes_in_group("enemy"):
			enemy_node.queue_free()

func give_random_upgrade():
	
	var random_upgrade = upgrades.keys().pick_random()
	var upgrade_value = upgrades[random_upgrade]
	
	print(player)
	
	if random_upgrade == "damage":
		player.play_dmg_upgrade_animation()
		base_player_damage += upgrade_value
	
	if random_upgrade == "projectile_speed":
		player.play_faster_bullets_upgrade_animation()
		base_bullet_spd += upgrade_value
	
	if random_upgrade == "health_increase":
		player.play_heal_upgrade_animation()
		player.health = min(player.health + upgrade_value, 10.0)
	
	print(random_upgrade)
	print(upgrade_value)

func next_round():
	
	if round_complete == true:
		
		if current_round == 11:
			final_round_finished = true
			go_to_end_screen()
			return
		
		give_random_upgrade()
		
		current_round += 1
		
		if current_round == 2:
			table_level.play_round_2_ani()
		
		if current_round == 3:
			table_level.play_round_3_ani()
		
		if current_round == 4:
			table_level.play_round_4_ani()
		
		if current_round == 5:
			table_level.play_round_5_ani()
		
		if current_round == 6:
			table_level.play_round_6_ani()
		
		if current_round == 7:
			table_level.play_round_7_ani()
		
		if current_round == 8:
			table_level.play_round_8_ani()
		
		if current_round == 9:
			table_level.play_round_9_ani()
		
		if current_round == 10:
			table_level.play_round_10_ani()
		
		if current_round == 11:
			table_level.play_round_11_ani()
		
		enemies_defeated = 0
		enemy_quota += 2
		print("Round : " +  str(current_round))
		
		base_enemy_health += 1.0
		base_enemy_spd += 10.0
		
		
		round_complete = false


func reset_upgrades():
	
	base_player_health = 10.0
	base_bullet_spd = 900.0 
	base_player_damage = 2.0
	
	current_round = 1
	enemy_quota = 10
	enemies_defeated = 0
	
	base_enemy_health = 4.0
	base_enemy_spd = 250.0


func go_to_end_screen():
	
	if final_round_finished == true:
		get_tree().change_scene_to_file("res://Unsalted - Turn Up The Fryer/table/final_screen.tscn")
