extends Node2D

func _ready() -> void:
	get_node("Board").hide()

func _on_play_pressed() -> void:
	get_node("Menu").hide()
	get_node("Board").show()

func _on_play_again_pressed() -> void:
	get_node("EndScreen").hide()
	get_node("Board").show()
