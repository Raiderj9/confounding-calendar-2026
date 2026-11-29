extends Node
var buttonOff = preload("res://Sprites/buttonOff.png")
var buttonOn = preload("res://Sprites/buttonOn.png")
func click_advance_button():
	Global.undo_controller.move_tape()


func _input(event):
	if event.is_action_released("x"):
		Global.tape.texture_normal = buttonOff
		print("Key released: ", OS.get_keycode_string(event.keycode))
		
	if not event is InputEventKey or not event.pressed or event.is_echo():
		return

	if Engine.is_editor_hint():
		if event is InputEventKey and event.pressed:
			if event.keycode == KEY_1:
				Global.undo_controller.change_board_state(1)
			elif event.keycode == KEY_2:
				Global.undo_controller.change_board_state(2)
			elif event.keycode == KEY_3:
				Global.undo_controller.change_board_state(3)

	#if event.keycode == KEY_X:
	#	if event.pressed:
	#		Global.tape.emit_signal("pressed")

			
	match event.keycode:
		KEY_W, KEY_UP:
			Global.undo_controller.move_player(Vector2i.UP)
		KEY_S, KEY_DOWN:
			Global.undo_controller.move_player(Vector2i.DOWN)
		KEY_A, KEY_LEFT:
			Global.undo_controller.move_player(Vector2i.LEFT)
		KEY_D, KEY_RIGHT:
			Global.undo_controller.move_player(Vector2i.RIGHT)
		KEY_Z:
			Global.undo_controller.undo()
		KEY_R:
			get_tree().reload_current_scene()
		KEY_X:
			#Global.undo_controller.move_tape()
			Global.tape.texture_normal = buttonOn
			Global.tape.emit_signal("pressed")
