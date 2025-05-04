extends EnemyAction

@export var min_damage := 2
@export var max_damage := 7

var damage := 0

func setup() -> void:
	damage = randi_range(min_damage, max_damage)
	intent.value = str(damage)
	
func perform_action() -> void:
	if not target or not enemy:
		return
	
	var tween = create_tween().set_trans(Tween.TRANS_QUINT)
	var start := enemy.global_position
	var end := target.global_position + Vector2.RIGHT * 32
	var damage_effect = DamageEffect.new()
	var target_array: Array[Node] = [target]
	damage_effect.amount = damage
	damage_effect.sound = sound
	
	tween.tween_property(enemy, "global_position", end, 0.4)
	tween.tween_callback(damage_effect.execute.bind(target_array))
	tween.tween_interval(0.25)
	tween.tween_property(enemy, "global_position", start, 0.4)
	
	tween.finished.connect(
		func(): Events.enemy_action_completed.emit(enemy)
	)
