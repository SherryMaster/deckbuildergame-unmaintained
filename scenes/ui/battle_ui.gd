extends CanvasLayer
class_name BattleUI

@export var char_stats: CharacterStats:
	set(value):
		char_stats = value
		mana_ui.char_stats = char_stats
		hand.char_stats = char_stats


@onready var hand: Hand = $Hand
@onready var mana_ui: ManaUI = $ManaUI
@onready var end_turn_button: Button = %EndTurnButton

func _ready() -> void:
	Events.player_hand_drawn.connect(_on_player_hand_drawn)
	end_turn_button.pressed.connect(_on_player_turn_ended)

func _on_player_hand_drawn():
	end_turn_button.disabled = false

func _on_player_turn_ended():
	end_turn_button.disabled = true
	Events.player_turn_ended.emit()
