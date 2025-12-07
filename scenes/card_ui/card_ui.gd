extends Control
class_name CardUI
signal reparent_requested(which_card_ui: CardUI)

const BASE_STYLEBOX := preload("res://resources/themes/card_base_stylebox.tres")
const HOVER_STYLEBOX := preload("res://resources/themes/card_hover_stylebox.tres")
const DRAGGING_STYLEBOX := preload("res://resources/themes/card_dragging_stylebox.tres")

@export var card: Card:
	set(value):
		if not is_node_ready():
			await ready
		card = value
		cost.text = str(card.cost)
		icon.texture = card.icon
		pass

@export var char_stats: CharacterStats:
	set(value):
		char_stats = value
		char_stats.stats_changed.connect(_on_char_stats_changed)

@onready var drop_point_detector: Area2D = $DropPointDetector
@onready var card_state_machine: CardStateMachine = $CardStateMachine
@onready var bg: Panel = $CardHolder/BG
@onready var cost: Label = $CardHolder/Cost
@onready var icon: TextureRect = $CardHolder/Icon
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var card_holder: Control = $CardHolder

var original_index := 0
var targets: Array[Node]
var parent: Control
var tween: Tween
var playable := true:
	set(value):
		playable = value
		
		if not playable:
			cost.add_theme_color_override("font_color", Color.RED)
			icon.modulate = Color(1, 1, 1, 0.5)
		else:
			cost.remove_theme_color_override("font_color")
			icon.modulate = Color(1, 1, 1, 1)

var disabled := false
var original_pivot_offset: Vector2

func _ready() -> void:
	Events.card_aim_started.connect(_on_card_drag_or_aiming_started)
	Events.card_aim_ended.connect(_on_card_drag_or_aim_started)
	Events.card_drag_started.connect(_on_card_drag_or_aiming_started)
	Events.card_drag_ended.connect(_on_card_drag_or_aim_started)
	card_state_machine.init(self)
	card_holder.global_position = global_position
	original_pivot_offset = pivot_offset

func animate_to_position(new_position: Vector2, duration: float) -> void:
	tween = create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "global_position", new_position, duration)

func play():
	if not card:
		return
	
	card.play(targets, char_stats)
	queue_free()

func _input(event: InputEvent) -> void:
	card_state_machine.on_input(event)

func _on_gui_input(event: InputEvent) -> void:
	card_state_machine.on_gui_input(event)

func _on_mouse_entered() -> void:
	card_state_machine.on_mouse_entered()

func _on_mouse_exited() -> void:
	card_state_machine.on_mouse_exited()

func _on_drop_point_detector_area_entered(area: Area2D) -> void:
	if not targets.has(area):
		targets.append(area)

func _on_drop_point_detector_area_exited(area: Area2D) -> void:
	targets.erase(area)

func _on_card_drag_or_aiming_started(used_card: CardUI):
	if used_card == self:
		return
	
	disabled = true

func _on_card_drag_or_aim_started(_card_ui: CardUI):
	disabled = false
	self.playable = char_stats.can_play_card(card)

func _on_char_stats_changed():
	self.playable = char_stats.can_play_card(card)
