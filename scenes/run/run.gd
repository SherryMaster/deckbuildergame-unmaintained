extends Node
class_name Run

const SHOP_SCENE = preload("res://scenes/shop/shop.tscn")
const TREASURE_SCENE = preload("res://scenes/treasure/treasure.tscn")
const MAP_SCENE = preload("res://scenes/map/map.tscn")
const CAMPFIRE_SCENE = preload("res://scenes/campfire/campfire.tscn")
const BATTLE_REWARD_SCENE = preload("res://scenes/battle_reward/battle_reward.tscn")
const BATTLE_SCENE = preload("res://scenes/battle/battle.tscn")

@export var run_startup: RunStartup

@onready var current_view: Node = $CurrentView
@onready var map_button: Button = %MapButton
@onready var battle_button: Button = %BattleButton
@onready var shop_button: Button = %ShopButton
@onready var treasure_button: Button = %TreasureButton
@onready var rewards_button: Button = %RewardsButton
@onready var campfire_button: Button = %CampfireButton

var character: CharacterStats

func _ready() -> void:
	if not run_startup:
		print("WARNING: No run startup found at Run Scene!")
		return
	
	match run_startup.type:
		RunStartup.Type.NEW_RUN:
			print("New Run Started!!!")
			character = run_startup.picked_character.create_instance()
			_start_run()
		RunStartup.Type.CONTINUE_RUN:
			# TODO: Continue the previous run
			print("TODO: Continue the previous run")
		_:
			print("WARNING: No Match Found in starting of run, Current Value: ", run_startup.type)

func _start_run():
	_setup_event_connections()
	# TODO: Generate map procedurally

func _change_view(scene: PackedScene):
	if current_view.get_child_count() > 0:
		current_view.get_child(0).queue_free()
	
	get_tree().paused = false
	if scene == BATTLE_SCENE:
		var battle: Battle = scene.instantiate()
		battle.char_stats = character
		current_view.add_child(battle)
	else:
		var new_view = scene.instantiate()
		current_view.add_child(new_view)

func _setup_event_connections():
	Events.battle_won.connect(_change_view.bind(BATTLE_REWARD_SCENE))
	Events.battle_reward_exited.connect(_change_view.bind(MAP_SCENE))
	Events.campfire_exited.connect(_change_view.bind(MAP_SCENE))
	Events.treasure_room_exited.connect(_change_view.bind(MAP_SCENE))
	Events.shop_exited.connect(_change_view.bind(MAP_SCENE))
	Events.map_exited.connect(_on_map_exited)
	
	map_button.pressed.connect(_change_view.bind(MAP_SCENE))
	battle_button.pressed.connect(_change_view.bind(BATTLE_SCENE))
	shop_button.pressed.connect(_change_view.bind(SHOP_SCENE))
	rewards_button.pressed.connect(_change_view.bind(BATTLE_REWARD_SCENE))
	treasure_button.pressed.connect(_change_view.bind(TREASURE_SCENE))
	campfire_button.pressed.connect(_change_view.bind(CAMPFIRE_SCENE))

func _on_map_exited():
	print("TODO: from map, change scene to room type.")
