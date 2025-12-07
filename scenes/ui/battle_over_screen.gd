extends Control
class_name BattleOverScreen

enum Type {WIN, LOOSE}

@onready var label: Label = %Label
@onready var win_button: Button = %WinButton
@onready var loose_button: Button = %LooseButton

func _ready():
	win_button.pressed.connect(
		func(): 
			MusicPlayer.stop()
			Events.battle_won.emit()
	)
	loose_button.pressed.connect(get_tree().reload_current_scene)
	Events.battle_over_screen_requested.connect(_on_battle_over_screen_requested)


func _on_battle_over_screen_requested(message: String, type: Type):
	label.text = message
	win_button.visible = type == Type.WIN
	loose_button.visible = type == Type.LOOSE
	show()
	get_tree().paused = true
