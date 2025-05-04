extends Panel
class_name ManaUI

@export var char_stats: CharacterStats:
	set(value):
		char_stats = value
		
		if not char_stats.stats_changed.is_connected(_on_stats_changed):
			char_stats.stats_changed.connect(_on_stats_changed)
		
		if not is_node_ready():
			await ready
		
		_on_stats_changed()

@onready var mana_label: Label = $ManaLabel


func _on_stats_changed():
	mana_label.text = "%s/%s" % [char_stats.mana, char_stats.max_mana]
