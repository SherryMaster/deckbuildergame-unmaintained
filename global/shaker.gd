extends Node

func shake(thing: Node2D, strength: float, duration: float = 0.2):
	if not thing:
		return
	
	var original_pos := thing.position
	var shake_count := 10
	var tween := create_tween()
	
	for i in shake_count:
		var shake_offset := Vector2(randf_range(-1, 1), randf_range(-1, 1))
		var target := original_pos + shake_offset * strength
		
		if i % 2 == 0:
			target = original_pos
		
		tween.tween_property(thing, "position", target, duration / float(shake_count))
		strength *= 0.75
	
	tween.finished.connect(
		func():
			if thing:
				thing.position = original_pos
	)
