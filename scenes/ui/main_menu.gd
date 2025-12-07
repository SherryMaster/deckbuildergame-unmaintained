extends Control

@onready var continue_button: Button = %Continue

const CHARACTER_SELECTOR = preload("res://scenes/ui/character_selector.tscn")

func _ready() -> void:
	pass

func _on_continue_pressed() -> void:
	print("continue")

func _on_new_run_pressed() -> void:
	get_tree().change_scene_to_packed(CHARACTER_SELECTOR)

func _on_exit_pressed() -> void:
	get_tree().quit()
