extends Control
signal req_pos_changed

var tween: Tween

@export var free_hand: bool = false

@onready var card_ui: CardUI = $".."

var req_pos: Vector2 = Vector2.ZERO:
	set(value):
		if value == req_pos:
			return
		
		req_pos = value
		req_pos_changed.emit()

func _ready() -> void:
	req_pos_changed.connect(animate_to_req_position)

func _process(delta: float) -> void:
	if free_hand:
		return
	req_pos = get_parent().global_position

func animate_to_req_position(duration: float = 0.5) -> void:
	tween = create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "global_position", req_pos, duration)
