extends Sprite2D

func _draw() -> void:
	#if size.x <= 0 or size.y <= 0:
	#	return
	var parent = get_parent()
	var tapeWidth = parent.tLength*3 + parent.borderWidth
	var tapeHeight = parent.cellHeight + 2 * parent.borderWidth
	var tapeArea = Vector2(tapeWidth,tapeHeight)

	draw_rect(Rect2(Vector2.ZERO, tapeArea), parent.borderColor)
	
	for i in range(parent.tLength):
		var rect = Rect2(
			parent.borderWidth + i * (parent.cellWidth + parent.dividerWidth),
			parent.borderWidth,
			parent.cellWidth,
			parent.cellHeight
		)
		draw_rect(rect, parent.GetStateColor(parent.tape[i]))

func _on_redraw_requested():
	queue_redraw()
