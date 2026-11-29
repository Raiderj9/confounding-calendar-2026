extends Node2D

@export var thisNode : int
var bulbOffTex = preload("res://Sprites/bulbOff.png")
var bulbOnTex = preload("res://Sprites/bulbOn.png")

func _physics_process(delta: float) -> void:
	#var origin: Vector2 = $DragPlug.global_position
	var p = get_parent()
	if p.linkNode != Global.curNode:
		self.texture = bulbOffTex
		return


	var button = get_tree().get_first_node_in_group("Tape")
	if p.state != button.tape[button.tapePos]:
		self.texture = bulbOffTex
		return

	self.texture = bulbOnTex
