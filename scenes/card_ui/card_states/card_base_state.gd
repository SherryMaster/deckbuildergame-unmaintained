extends CardState

const CARD_HOVER_SFX = preload("res://art/card_hover.mp3")

func enter() -> void:
	if not card_ui.is_node_ready():
		await card_ui.ready
	
	if card_ui.tween and card_ui.tween.is_running():
		card_ui.tween.kill()
	
	card_ui.bg.set("theme_override_styles/panel", card_ui.BASE_STYLEBOX)
	card_ui.reparent_requested.emit(card_ui)
	card_ui.pivot_offset = card_ui.original_pivot_offset
	Events.tooltip_hide_requested.emit()

func on_gui_input(event: InputEvent) -> void:
	if not card_ui.playable or card_ui.disabled:
		return
	
	if event.is_action_pressed("left_mouse"):
		card_ui.pivot_offset = card_ui.get_global_mouse_position() - card_ui.global_position
		transition_requested.emit(self, CardState.State.CLICKED)

func on_mouse_entered() -> void:
	if not card_ui.playable or card_ui.disabled:
		return
	
	card_ui.bg.set("theme_override_styles/panel", card_ui.HOVER_STYLEBOX)
	Events.tooltip_show_requested.emit(card_ui.card)
	SFXPlayer.play(CARD_HOVER_SFX)

func on_mouse_exited() -> void:
	if not card_ui.playable or card_ui.disabled:
		return
	
	card_ui.bg.set("theme_override_styles/panel", card_ui.BASE_STYLEBOX)
	Events.tooltip_hide_requested.emit()
