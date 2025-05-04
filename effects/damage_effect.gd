extends Effect
class_name DamageEffect

var amount := 0

func execute(targets: Array[Node]):
	for target in targets:
		if not target:
			continue
		if target is Player or target is Enemy:
			target.take_damage(amount)
			SFXPlayer.play(sound)
