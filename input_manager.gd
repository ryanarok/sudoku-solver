extends ColorRect

func _input(event):
	if event is InputEventMouseButton:
		if event.pressed:
			var point = event.position - position
			var cell : Vector2i = ceil(point*9/size)
			get_parent().select_cell(cell)

	if event is InputEventKey:
		if event.is_action_released('submit'):
			#get_parent().read_txt()
			get_parent().set_posibilities()
			get_parent().solve()
		if event.is_action_pressed('ui_left'):
			get_parent().select_cell(Vector2i(get_parent().selected_cell.x-1,get_parent().selected_cell.y))
		if event.is_action_pressed('ui_right'):
			get_parent().select_cell(Vector2i(get_parent().selected_cell.x+1,get_parent().selected_cell.y))
		if event.is_action_pressed('ui_up'):
			get_parent().select_cell(Vector2i(get_parent().selected_cell.x,get_parent().selected_cell.y-1))
		if event.is_action_pressed('ui_down'):
			get_parent().select_cell(Vector2i(get_parent().selected_cell.x,get_parent().selected_cell.y+1))
		
		if event.is_released():
			var keycode : String = event.as_text_physical_keycode()
			if keycode.right(1).is_valid_int():
				get_parent().toggle_number_in_s_cell(int(keycode.right(1)))

@onready var numbers_texture = load("res://CellNumbers.tscn")

func _ready():
	for i in range(1,10):
		for j in range(1,10):
			var cell = numbers_texture.instantiate()
			cell.material = cell.material.duplicate()
			cell.name = "Cell"+str(i)+str(j)
			
			var offset = size/9.0
			add_child(cell)
			cell.position = Vector2(i-1,j-1)*offset+offset/2.0-cell.size/2
