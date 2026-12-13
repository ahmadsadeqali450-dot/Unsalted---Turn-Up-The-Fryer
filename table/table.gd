extends Node2D

@onready var round_animations: AnimationPlayer = $round_animations

func _ready() -> void:
	
	GameManager.table_level = self


func play_round_1_ani():
	
	round_animations.play("round_1")

func play_round_2_ani():
	
	round_animations.play("round_2")

func play_round_3_ani():
	
	round_animations.play("round_3")

func play_round_4_ani():
	
	round_animations.play("round_4")

func play_round_5_ani():
	
	round_animations.play("round_5")

func play_round_6_ani():
	
	round_animations.play("round_6")

func play_round_7_ani():
	
	round_animations.play("round_7")

func play_round_8_ani():
	
	round_animations.play("round_8")

func play_round_9_ani():
	
	round_animations.play("round_9")

func play_round_10_ani():
	
	round_animations.play("round_10")

func play_round_11_ani():
	
	round_animations.play("round_11")
