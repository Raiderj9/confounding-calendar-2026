extends Node2D
var slotOffTex = preload("res://Sprites/slotNo.png")
var slotOnTex = preload("res://Sprites/slotHover.png")
@export var isRight : bool
@export var nodeNum : int

func _physics_process(delta: float) -> void:
	
	if Global.heldWire == null:
		self.texture = slotOffTex
		return
	if not self.is_in_group("Slots"):
		return
	var shiftPos = Global.heldWire.global_position
	var dis = global_position.distance_squared_to(shiftPos)

	if dis < 30:
		self.texture = slotOnTex
		return
	else:
		self.texture = slotOffTex
