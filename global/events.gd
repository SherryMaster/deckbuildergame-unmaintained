extends Node

# Card
signal card_drag_started(card_ui: CardUI)
signal card_drag_ended(card_ui: CardUI)
signal card_aim_started(card_ui: CardUI)
signal card_aim_ended(card_ui: CardUI)
signal card_played(card: Card)

# Tooltip
signal tooltip_show_requested(card: Card)
signal tooltip_hide_requested()

# Player
signal player_hand_drawn
signal player_hand_discarded
signal player_turn_ended
signal player_hurt
signal player_died

# Enemy
signal enemy_action_completed(enemy: Enemy)
signal enemy_turn_ended

# Battle
signal battle_over_screen_requested(message: String, type: BattleOverScreen.Type)
