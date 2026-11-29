extends Node2D

@export var thisNode : int
var bulbOffTex = preload("res://Sprites/bulbOff.png")
var bulbOnTex = preload("res://Sprites/bulbOn.png")

func _physics_process(delta: float) -> void:
	#var origin: Vector2 = $DragPlug.global_position
	if Global.curNode == thisNode:
		self.texture = bulbOnTex
	else:
		self.texture = bulbOffTex
