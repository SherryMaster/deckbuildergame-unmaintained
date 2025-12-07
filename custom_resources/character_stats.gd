extends Stats
class_name CharacterStats

@export_group("Visuals")
@export var character_name: String
@export_multiline var description: String
@export var character_portrait: Texture

@export_group("Gameplay Data")
@export var starting_deck: CardPile
@export var cards_per_turn: int
@export var max_mana: int

var deck: CardPile
var draw_pile: CardPile
var discard: CardPile

var mana: int:
	set(value):
		mana = value
		stats_changed.emit()

func reset_mana():
	mana = max_mana

func can_play_card(card: Card):
	return mana >= card.cost

func take_damage(damage: int) -> void:
	var initial_hp := health
	super.take_damage(damage)
	if initial_hp > health:
		Events.player_hurt.emit()

func create_instance():
	var instance: CharacterStats = self.duplicate()
	instance.health = max_health
	instance.block = 0
	instance.reset_mana()
	instance.deck = instance.starting_deck.duplicate()
	instance.draw_pile = CardPile.new()
	instance.discard = CardPile.new()
	return instance
