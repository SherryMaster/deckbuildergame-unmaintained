extends Area2D
class_name Enemy

const ARROW_OFFSET := 5
const WHITE_SPRITE_MATERIAL = preload("res://art/white_sprite_material.tres")
@export var stats: EnemyStats:
	set(value):
		stats = value.create_instance()
		
		if not stats.stats_changed.is_connected(update_stats):
			stats.stats_changed.connect(update_stats)
			stats.stats_changed.connect(update_action)
		
		update_enemy()

@onready var image: Sprite2D = $Image
@onready var arrow: Sprite2D = $Arrow
@onready var stats_ui: StatsUI = $StatsUI
@onready var intent_ui: IntentUI = $IntentUI

var enemy_action_picker: EnemyActionPicker
var current_action: EnemyAction:
	set(value):
		current_action = value
		if current_action:
			current_action.setup()
			intent_ui.intent = current_action.intent

func setup_ai():
	if enemy_action_picker:
		enemy_action_picker.queue_free()
	
	var new_action_picker: EnemyActionPicker = stats.ai.instantiate()
	add_child(new_action_picker)
	enemy_action_picker = new_action_picker
	enemy_action_picker.enemy = self

func update_stats() -> void:
	stats_ui.update_stats(stats)

func update_enemy() -> void:
	if stats is not Stats:
		return
	if not is_inside_tree():
		await ready
	
	image.texture = stats.art
	arrow.position = Vector2.RIGHT * (image.get_rect().size.x / 2 + ARROW_OFFSET)
	setup_ai()
	update_stats()

func do_turn():
	stats.block = 0
	
	if not current_action:
		return
	
	intent_ui.start_animation()
	await intent_ui.intent_animation_completed
	current_action.perform_action()

func update_action():
	if not enemy_action_picker:
		return
	
	if not current_action:
		current_action = enemy_action_picker.get_action()
		return
	
	var new_conditional_action := enemy_action_picker.get_first_conditional_action()
	if new_conditional_action and current_action != new_conditional_action:
		current_action = new_conditional_action

func take_damage(damage: int) -> void:
	if stats.health <= 0:
		return
	
	image.material = WHITE_SPRITE_MATERIAL
	
	var tween := create_tween()
	tween.tween_callback(stats.take_damage.bind(damage))
	tween.tween_callback(Shaker.shake.bind(self, 16, 0.15))
	tween.tween_interval(0.16)
	
	tween.finished.connect(
		func():
			image.material = null
			
			if stats.health <= 0:
				queue_free()
	)

func _on_area_entered(_area: Area2D) -> void:
	arrow.show()

func _on_area_exited(_area: Area2D) -> void:
	arrow.hide()
