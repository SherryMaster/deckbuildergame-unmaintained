extends CardState

const CARD_DRAG_SFX = preload("res://art/card_select.mp3")
const THRESHOLD_TIME := 0.05

var minimum_time_elapsed: bool

func enter() -> void:
	var ui_layer := get_tree().get_first_node_in_group("ui_layer")
	if ui_layer:
		card_ui.reparent(ui_layer)
	
	Events.card_drag_started.emit(card_ui)
	
	minimum_time_elapsed = false
	var threshold_timer := get_tree().create_timer(THRESHOLD_TIME, false)
	threshold_timer.timeout.connect(func(): minimum_time_elapsed = true)
	card_ui.bg.set("theme_override_styles/panel", card_ui.DRAGGING_STYLEBOX)
	SFXPlayer.play(CARD_DRAG_SFX)

func exit() -> void:
	Events.card_drag_ended.emit(card_ui)

func on_input(event: InputEvent) -> void:
	var single_targeted := card_ui.card.is_single_targeted()
	var mouse_motion := event is InputEventMouseMotion
	var cancel = Input.is_action_pressed("right_mouse")
	var confirm = Input.is_action_just_pressed("left_mouse") or Input.is_action_just_released("left_mouse")
	
	if single_targeted and mouse_motion and card_ui.targets.size() > 0:
		transition_requested.emit(self, CardState.State.AIMING)
		return
	
	if mouse_motion:
		card_ui.global_position = card_ui.get_global_mouse_position() - card_ui.pivot_offset
	
	if cancel:
		transition_requested.emit(self, CardState.State.BASE)
	elif minimum_time_elapsed and confirm:
		transition_requested.emit(self, CardState.State.RELEASED)
