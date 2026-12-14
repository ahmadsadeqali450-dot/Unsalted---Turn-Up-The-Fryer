extends CharacterBody2D

enum enemy_states {
	chase,
	attack,
	death
}

@onready var enemy_animations: AnimatedSprite2D = $AnimatedSprite2D

var current_state = enemy_states.chase
var player : Node2D
var is_dying := false

var health := 10.0
var enemy_spd := 0.0

var direction : Vector2
var knockback_velo : Vector2
@export var knockback_frict := 750.0
var knockback_strength := 500.0

var player_in_attack_range := false
@export var dmg := 2.0

@export var can_attack := true
@onready var cooldown_timer: Timer = $cooldown_timer

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	
	
	health = GameManager.base_enemy_health
	enemy_spd = GameManager.base_enemy_spd
	
	$ProgressBar.max_value = health
	$ProgressBar.value = health
	
	print("Health: ", health, " Speed: ", enemy_spd)

func _physics_process(delta: float) -> void:
	
	direction = (player.global_position - global_position).normalized()
	
	match current_state:
		
		enemy_states.chase:
			chase(delta)
		
		enemy_states.attack:
			attack(delta)
		
		enemy_states.death:
			death(delta)
	
	# call knockback
	
	if current_state != enemy_states.death:
		velocity += knockback_velo
		knockback_velo = knockback_velo.move_toward(
			Vector2.ZERO,
			knockback_frict * delta
		)

	#enemy animations
	
	if direction.x < 0:
		enemy_animations.flip_h = false
	
	elif direction.x > 0:
		enemy_animations.flip_h = true
	
	
	move_and_slide()

func chase(delta : float) -> void:
	
	velocity = direction * enemy_spd

func attack(delta : float) -> void:
	
	velocity.x = 0
	velocity.y = 0
	
	if player_in_attack_range == true and can_attack:
		player.take_damage(dmg, global_position)
		print("player_hit")
		
		can_attack = false
		
		cooldown_timer.start()
	
	else:
		return

func death(delta : float) -> void:
	
	if is_dying:
		return
	
	is_dying = true
	
	velocity = Vector2.ZERO
	
	GameManager.enemy_killed()
	
	enemy_animations.play("death")
	await enemy_animations.animation_finished
	
	queue_free()

func _on_detect_player_body_entered(body: Node2D) -> void:
	
	if body == player:
		player_in_attack_range = true
	
		current_state = enemy_states.attack


func _on_detect_player_body_exited(body: Node2D) -> void:
	
	if body == player:
		player_in_attack_range = false
	
		current_state = enemy_states.chase


func _on_cooldown_timer_timeout() -> void:
	
	can_attack = true

func take_damage(damage : float) -> void:
	
	health -= damage
	$ProgressBar.value = health
	apply_knockback()
	
	if health <= 0.0:
		$detect_player.process_mode = Node.PROCESS_MODE_DISABLED
		current_state = enemy_states.death

func apply_knockback():
	
	var knockback_direction = (global_position - player.global_position).normalized()
	
	knockback_velo = knockback_strength * knockback_direction
