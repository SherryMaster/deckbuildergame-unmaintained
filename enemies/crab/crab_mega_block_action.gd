extends EnemyAction

@export var block := 15
@export var hp_threshold := 6
@export var one_time := true

var times_used := 0

func is_performable():
	if not target or not enemy:
		return false
	
	if one_time and times_used:
		return false
	
	var is_low := enemy.stats.health <= hp_threshold
	times_used += 1 if is_low else 0
	
	return is_low
	
func perform_action() -> void:
	if not target or not enemy:
		return
	
	var block_effect := BlockEffect.new()
	block_effect.amount = block
	block_effect.sound = sound
	block_effect.execute([enemy])
	
	get_tree().create_timer(0.6, false).timeout.connect(
		func(): Events.enemy_action_completed.emit(enemy)
	)
