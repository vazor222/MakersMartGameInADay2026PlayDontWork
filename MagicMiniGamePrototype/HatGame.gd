extends Node

@export var hatLeft:Node
@export var hatMiddle:Node
@export var hatRight:Node


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func startShuffle():
	print('start shuffle in hat game')
	hatLeft.drop()
	hatMiddle.drop()
	hatRight.drop()
