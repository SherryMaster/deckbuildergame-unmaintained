extends HBoxContainer
class_name Hand

@export var char_stats: CharacterStats

const CARD_UI = preload("res://scenes/card_ui/card_ui.tscn")

func add_card(card: Card):
	var new_card = CARD_UI.instantiate()
	new_card.reparent_requested.connect(_on_card_reparent_requested)
	new_card.card = card
	new_card.parent = self
	new_card.char_stats = char_stats
	add_child(new_card)

func discard_card(card: CardUI):
	card.animation_player.play("exit")
	await card.animation_player.animation_finished
	card.queue_free()

func disable_hand():
	for card in get_children():
		card.disabled = true

func _on_card_reparent_requested(child: CardUI):
	child.reparent(self)
	var new_index = clampi(child.original_index, 0, get_child_count())
	move_child.call_deferred(child, new_index)
