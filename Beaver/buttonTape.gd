
extends TextureButton
class_name TapeController

signal tape_advancing

var tape = Array()
var tapePos = 0
var tLength = 31
var advRes #for User input feedback

const cellHeight = 3
const cellWidth = 2

const borderColor = Color("#0a0a16")
const borderWidth = 1
const dividerWidth = 1

func _ready() -> void:
	Global.curNode = 1
	tape.resize(tLength)
	for i in range(tLength):
		tape[i] = 0

	tapePos = 15
	tape[tapePos] = 1

	iterate()


# UNDO SYSTEM

func get_state() -> Dictionary:
	return {
		"tape": tape.duplicate(),
		"tapePos": tapePos,
		"global": Global.get_state()
	}

func save_state() -> Dictionary:
	return get_state()

func restore_state(state: Dictionary) -> void:
	tape = state["tape"].duplicate()
	tapePos = state["tapePos"]

	Global.restore_state(state["global"])

	iterate()

func _notification(what: int) -> void:
	if what == NOTIFICATION_RESIZED:
		iterate()

func iterate() -> void:
	$tapeTex.queue_redraw()
	$Arrow.position.x = borderWidth + tapePos * (cellWidth + dividerWidth) + 1 + $tapeTex.position.x

func GetStateColor(state) -> Color:
	if state == 2:
		return Color("#8c0013")
	elif state == 1:
		return Color("#fe5a8f")
	return Color("#f8e5d7")


func moveTapeLeft() -> void:
	tapePos -= 1
	if tapePos < 0:
		tapePos = tLength - 1

	tape[tapePos] = (tape[tapePos] + 1) % 3
	iterate()


func moveTapeRight() -> void:
	tapePos += 1
	if tapePos >= tLength:
		tapePos = 0

	tape[tapePos] = (tape[tapePos] + 1) % 3
	iterate()

func _on_pressed() -> void:
#	if player.is_moving or player.is_dead or "goal" in player.get_collected_items():
#		return
#	advRes = advance()
	Global.undo_controller.move_tape()

func advance() -> int:
	Global.audio_player.play_machine_activate()
	Global.plugs = get_tree().get_nodes_in_group("Plug")

	for p in Global.plugs:
		if p.linkNode != Global.curNode:
			continue

		if p.state != tape[tapePos]:
			continue

		var dragPlug = p.get_node("DragPlug")

		if not dragPlug.isLocked:
			send_missing_wire_blink()
			return -1

		tape_advancing.emit()

		Global.curNode = dragPlug.conNode

		if dragPlug.conRight:
			moveTapeRight()
		else:
			moveTapeLeft()
		return tape[tapePos]

	return -1

func send_missing_wire_blink():
	Global.audio_player.play_wire_missing()
	# Blink for missing wire on activate tape advancement
	pass
