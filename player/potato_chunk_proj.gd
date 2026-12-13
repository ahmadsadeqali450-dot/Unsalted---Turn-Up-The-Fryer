extends Area2D

var potato_chunk_spd := 0.0
var damage := 0.0
var direction : Vector2

func _ready() -> void:
	potato_chunk_spd = GameManager.base_bullet_spd
	damage = GameManager.base_player_damage
	$lifetime.start()
	
	rotation = randi_range(2, 20)

func _physics_process(delta: float) -> void:
	
	
	position += direction * potato_chunk_spd * delta
	
	


func _on_body_entered(body: Node2D) -> void:
	
	if body.is_in_group("enemy"):
		body.take_damage(damage)
		queue_free()
	
	elif body.is_in_group("other_objects"):
		queue_free()


func _on_lifetime_timeout() -> void:
	queue_free()
