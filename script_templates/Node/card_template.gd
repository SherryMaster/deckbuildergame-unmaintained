# meta-name: Card Logic
# meta-description: The Logic that is executed once the card is played
extends Card

@export var optional_sound: AudioStream

func apply_effects(targets: Array[Node]) -> void:
	print("Card got played for targets: ", targets)
