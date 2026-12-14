extends CharacterBody2D

@onready var animation: AnimatedSprite2D = $AnimatedSprite2D


var enemy : Node2D
@export var health := 0.0

@export var spd := 500.0
@export var accel := 2500.0
@export var frict := 2000.0

@export var potato_chunk : PackedScene
@export var muzzle : Marker2D

var knockback_velo : Vector2
@export var knockback_frict := 500.0
var knockback_strength := 125.0

func _ready() -> void:
	GameManager.player = self
	
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	health = GameManager.base_player_health
	
	enemy = get_tree().get_first_node_in_group("enemy")

func _process(_delta):
	$custom_cursor.global_position = get_global_mouse_position()

func _physics_process(delta: float) -> void:
	
	# inputs & movement code
	
	var input_dir = Input.get_vector("left", "right", "up", "down").normalized()
	
	
	if input_dir:
		velocity = velocity.move_toward(
			input_dir * spd,
			accel * delta
		)
	
	else:
		velocity = velocity.move_toward(
			Vector2.ZERO,
			frict * delta
		)
	
	velocity += knockback_velo
	
	knockback_velo = knockback_velo.move_toward(
		Vector2.ZERO,
		knockback_frict * delta
	)
	
	# handle flipping
	
	if input_dir.x < 0:
		animation.flip_h = true
	
	elif input_dir.x > 0:
		animation.flip_h = false
	
	if animation.flip_h == true:
		muzzle = $leftmuzzle
	elif animation.flip_h == false:
		muzzle = $rightmuzzle
	
	if Input.is_action_just_pressed("escape"):
		$PlayerUI/pause_screen.show()
		get_tree().paused = true
	
	update_health()
	
	# handle shooting
	
	if Input.is_action_just_pressed("throw"):
		throw()
	
	# animations
	
	if velocity.x > 0 or velocity.x < 0 or velocity.y > 0 or velocity.y < 0:
		animation.play("walk")
	
	elif velocity.x == 0:
		animation.play("idle")
	
	move_and_slide()

func take_damage(damage, attacker_position) -> void:
	
	health -= damage
	print(health)
	update_health()
	
	apply_knockback(attacker_position)
	
	if health <= 0:
		GameManager.reset_upgrades()
		get_tree().change_scene_to_file("res://Unsalted - Turn Up The Fryer/table/title.tscn")

func throw():
	
	var mouse_pos = get_global_mouse_position()
	var direction = (mouse_pos - muzzle.global_position).normalized()
	var chunk = potato_chunk.instantiate()
	
	chunk.direction = direction
	chunk.global_position = muzzle.global_position
	
	get_tree().current_scene.add_child(chunk)


func apply_knockback(attacker_position):
	
	var knockback_direction = (global_position - attacker_position).normalized()
	
	knockback_velo = knockback_direction * knockback_strength


func show_pulse_animation():
	
	$PlayerUI/crank_pulse_animation.show()

func show_pulse_animation_hide():
	
	$PlayerUI/crank_pulse_animation.hide()

func play_dmg_upgrade_animation():
	
	$upgrade_animations.play("dmg_up")

func play_heal_upgrade_animation():
	
	$upgrade_animations.play("hp_up")

func play_faster_bullets_upgrade_animation():
	
	$upgrade_animations.play("proj_spd_up")


func _on_resume_pressed() -> void:
	get_tree().paused = false
	$PlayerUI/pause_screen.hide()


func _on_exit_pressed() -> void:
	GameManager.reset_upgrades()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Unsalted - Turn Up The Fryer/table/title.tscn")

func update_health():
	
	$PlayerUI/ProgressBar.value = health
