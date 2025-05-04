extends HBoxContainer
class_name IntentUI

signal intent_animation_completed

@export var intent: Intent:
	set(value):
		intent = value
		self.show()
		intent_icon.texture = intent.icon
		if not intent.value:
			value_label.hide()
		else:
			value_label.show()
			value_label.text = intent.value
		
@onready var intent_icon: TextureRect = $IntentIcon
@onready var value_label: Label = $ValueLabel
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func start_animation():
	var tween = create_tween().set_parallel()
	tween.tween_property(self, "scale", Vector2(2, 2), 1)
	tween.tween_property(self, "modulate", Color(1, 1, 1, 0), 1)
	
	await tween.finished
	intent_animation_completed.emit()
	
func reset():
	scale = Vector2(1, 1)
	modulate = Color(1, 1, 1, 1)
