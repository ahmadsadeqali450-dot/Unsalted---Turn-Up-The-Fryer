extends CanvasLayer

func _process(delta: float) -> void:
	
	$Control/VBoxContainer/Round.text = str("Round : ", GameManager.current_round)
	$Control/VBoxContainer/Quota.text = str(GameManager.enemies_defeated," / ",  GameManager.enemy_quota)
