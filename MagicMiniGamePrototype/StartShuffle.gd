extends Area2D

@export var hatGame:Node
@export var label:Label

var isShuffling:bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	input_event.connect(_on_input_event)
	get_tree().get_first_node_in_group('hat_left').lift()
	get_tree().get_first_node_in_group('hat_middle').lift()
	get_tree().get_first_node_in_group('hat_right').lift()
	isShuffling = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int):
	if isShuffling:
		return
	if Input.is_action_just_pressed('mouse_click'):
		print('start shuffle')
		isShuffling = true
		hatGame.startShuffle()
		get_tree().get_first_node_in_group('hat_left').start_shuffle()
		get_tree().get_first_node_in_group('hat_middle').start_shuffle()
		get_tree().get_first_node_in_group('hat_right').start_shuffle()

func continue_shuffle():
	print('continue shuffle')
	get_tree().get_first_node_in_group('hat_left').shuffle()
	get_tree().get_first_node_in_group('hat_middle').shuffle()
	get_tree().get_first_node_in_group('hat_right').shuffle()

func end_shuffle():
	isShuffling = false
	label.text = "Guess"
	get_tree().get_first_node_in_group('magic_office').ready_to_guess()

func guessed():
	label.text = "Start"
