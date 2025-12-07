extends CanvasLayer
class_name RedTint

@onready var texture_rect: TextureRect = $TextureRect

var tween: Tween

func _ready() -> void:
	texture_rect.hide()
	Events.player_hurt.connect(animate_tint)

func animate_tint() -> void:
	texture_rect.show()
	var r = texture_rect.modulate.r
	var g = texture_rect.modulate.g
	var b = texture_rect.modulate.b
	texture_rect.modulate = Color(r, g, b, 0.0)
	if tween and tween.is_running():
		tween.kill()
	tween = create_tween()
	tween.tween_property(texture_rect, "modulate", Color(r, g, b, 1.0), 0.05)
	tween.tween_property(texture_rect, "modulate", Color(r, g, b, 0.0), 0.3)
	
	tween.finished.connect(
		func():
			texture_rect.hide()
	)
	
	
