# meta-name: Enemy Action
# meta-description: The action that enemy will play during it's turn

extends EnemyAction

@export var value: int = 0

func setup():
	# Will execute before the enemy shows the intent
	intent.value = str(value)

func perform_action() -> void:
	if not target or not enemy:
		return
	
	var tween = create_tween().set_trans(Tween.TRANS_QUINT)
	var start := enemy.global_position
	var end := target.global_position + Vector2.RIGHT * 32
	
	# Choose your effect and delete the rest
	var damage_effect = DamageEffect.new()
	damage_effect.amount = value
	damage_effect.sound = sound
	
	var block_effect := BlockEffect.new()
	block_effect.amount = value
	block_effect.sound = sound
	
	get_tree().create_timer(0.6, false).timeout.connect(
		func(): Events.enemy_action_completed.emit(enemy)
	)
