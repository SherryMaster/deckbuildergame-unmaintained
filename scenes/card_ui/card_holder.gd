extends Control

var tween: Tween

# Store the desired global position (in screen coordinates).
var desired_global_position: Vector2

func _ready():
	# Initialize with current global position.
	desired_global_position = get_global_rect().position

func _process(_delta):
	# Calculate the offset needed to counteract parent movement.
	var current_global_pos = get_global_rect().position
	var parent_global_pos = get_parent_control().get_global_rect().position
	var offset = desired_global_position - parent_global_pos
	
	# Set the child's position relative to the parent.
	rect_position = offset

# Override setting of "rect_position" to track global position.
func _set(property: StringName, value) -> bool:
	if property == "rect_position":
		# Update desired global position based on parent's current position.
		desired_global_position = get_parent_control().get_global_rect().position + value
		return false  # Allow default behavior (rect_position is still set)
	return false

# Helper to safely get the parent Control node.
func get_parent_control() -> Control:
	return get_parent() as Control

func animate_to_position(new_position: Vector2, duration: float = 0.2) -> void:
	top_level=true
	tween = create_tween().set_trans(Tween.TRANS_CIRC).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "global_position", new_position, duration)
	tween.finished.connect(
		func():
			top_level=false
	)
