extends Node

@onready var grid = %Grid

var selected_cell := Vector2i(-1,-1)

var pos : Array

var ans = {}

func _ready():
	#Create the posibilities matrix
	for i in range(0,10):
		var na : Array
		for j in range(0,10):
			na.append(Set.new())
		pos.append(na)

func select_cell(cell): #Select the cell
	selected_cell = cell
	grid.material.set_shader_parameter("selected_cell", cell)
	
func toggle_number_in_cell(number, cell):
	pos[cell.x][cell.y].toggle(number)
	for cell_img in grid.get_children():
		if cell_img.name == "Cell"+str(cell.x)+str(cell.y):
		#var cell_img = grid.find_child("Cell"+str(cell.x)+str(cell.y))
			var arr = cell_img.material.get_shader_parameter("has")
			arr[number] = 1 - arr[number]
			cell_img.material.set_shader_parameter("has", arr)
			pass

func change_img_in_cell(number, cell):
	for cell_img in grid.get_children():
		if cell_img.name == "Cell"+str(cell.x)+str(cell.y):
		#var cell_img = grid.find_child("Cell"+str(cell.x)+str(cell.y))
			var arr = cell_img.material.get_shader_parameter("has")
			for i in range(1,10):
				arr[i] = 1
			cell_img.material.set_shader_parameter("has", arr)
			cell_img.texture = load("res://Images/"+str(number)+".png")
		
func toggle_number_in_s_cell(number):
	toggle_number_in_cell(number, selected_cell) 

func set_posibilities(): #Set all the initial posibilities
	for i in range(1,10):
		for j in range(1,10):
			if pos[i][j].empty():
				for k in range(1,10):
					toggle_number_in_cell(k, Vector2i(i,j))

func solve(): #Iterates over all the sure cells and start the dfs
	for i in range(1,10):
		for j in range(1,10):
			if pos[i][j].sure():
				solve_dfs(Vector2i(i,j))

func get_first_row_in_group(cell):
	return (cell.x-1)-(cell.x-1)%3+1
	
func get_first_column_in_group(cell):
	return (cell.y-1)-(cell.y-1)%3+1

func solve_dfs(u : Vector2i):
	select_cell(u)
	var value = pos[u.x][u.y].sure()
	ans[u]=value
	#toggle_number_in_cell(value, Vector2i(u.x,u.y))
	pos[u.x][u.y].remove(value)
	change_img_in_cell(value, u)
	#Eliminacion horizontal
	for i in range(1,10):
		print(i,u.y)
		if pos[i][u.y].has(value):
			toggle_number_in_cell(value, Vector2i(i,u.y))
	
	#Eliminacion vertical
	for j in range(1,10):
		if pos[u.x][j].has(value):
			toggle_number_in_cell(value, Vector2i(u.x,j))
	
	#Eliminacion grupal
	for i in range(get_first_row_in_group(u),get_first_row_in_group(u)+3):
		for j in range(get_first_column_in_group(u),get_first_column_in_group(u)+3):
			if pos[i][j].has(value):
				toggle_number_in_cell(value, Vector2i(i,j))
	
	#Extend
	#Horizontal
	for i in range(1,10):
		print(i,u.y)
		if pos[i][u.y].sure():
			solve_dfs(Vector2i(i,u.y))
	
	#Vertical
	for j in range(1,10):
		if pos[u.x][j].sure():
			solve_dfs(Vector2i(u.x,j))
	
	#Grupal
	for i in range(get_first_row_in_group(u),get_first_row_in_group(u)+3):
		for j in range(get_first_column_in_group(u),get_first_column_in_group(u)+3):
			if pos[i][j].sure():
				solve_dfs(Vector2i(i,j))


	
func read_txt():
	var file = FileAccess.open("res://Levels/level3.txt",FileAccess.READ)
	for i in range(1,10):
		var l = file.get_line()
		for j in range(0,9):
			if l[j]!='x':
				toggle_number_in_cell(int(l[j]), Vector2i(j+1,i))
