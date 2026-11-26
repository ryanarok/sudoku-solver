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
	
func get_row(cell : Vector2i) -> Array:
	var ret = []
	for i in range(1,10):
		ret.append(Vector2i(i,cell.y))
	return ret	
func get_column(cell : Vector2i) -> Array:
	var ret = []
	for i in range(1,10):
		ret.append(Vector2i(cell.x,i))
	return ret
func get_group(cell : Vector2i) -> Array:
	var ret = []
	for i in range(get_first_row_in_group(cell),get_first_row_in_group(cell)+3):
		for j in range(get_first_column_in_group(cell),get_first_column_in_group(cell)+3):
			ret.append(Vector2i(i,j))
	return ret

func sweep_dfs(cells : Array):
	for cell in cells:
		if pos[cell.x][cell.y].sure():
			solve_dfs(cell)
			
func remove_posibility(cells : Array, value: int):
	for cell in cells:
		if pos[cell.x][cell.y].has(value):
			toggle_number_in_cell(value, Vector2i(cell.x ,cell.y))

func equset(cells : Array):
	var effect = false
	var ocurrency : Array
	for i in range(0,10):
		ocurrency.append(Set.new())
		
	for cell in cells:
		for elem in pos[cell.x][cell.y].elements:
			ocurrency[elem].add(cell)
			
	for i in range(1,10):
		if ocurrency[i].empty(): continue
		var count = 1
		var count_cell = [i]
		for j in range(i+1,10):
			if ocurrency[j].equal_to(ocurrency[i]):
				count+=1
				count_cell.append(j)
			if count == ocurrency[i].size():
				for cell in ocurrency[i].elements:
					for k in range(1,10):
						if not k in count_cell:
							if pos[cell.x][cell.y].has(k):
								toggle_number_in_cell(k, Vector2i(cell.x ,cell.y))
								effect = true
								print(cell)
	if effect:	solve()

func solve_dfs(u : Vector2i):
	select_cell(u)
	var value = pos[u.x][u.y].sure()
	ans[u]=value
	pos[u.x][u.y].remove(value)
	change_img_in_cell(value, u)
	
	#Eliminacion 
	remove_posibility(get_row(u), value)	#Horizontal
	remove_posibility(get_column(u), value)	#Vertical
	remove_posibility(get_group(u), value)	#Grupal
	
	#Extend
	sweep_dfs(get_row(u))	#Horizontal
	sweep_dfs(get_column(u))#Vertical
	sweep_dfs(get_group(u))	#Grupal
	
	print("R")
	for i in range(1,10):
		equset(get_row(Vector2i(1,i)))
		
	print("C")
	for i in range(1,10):
		equset(get_column(Vector2i(i,1)))
		
	print("G")
	for i in range(1,4):
		for j in range(1,4):
			equset(get_group(Vector2i(i*3,j*3)))
	
func read_txt():
	var file = FileAccess.open("res://Levels/level3.txt",FileAccess.READ)
	for i in range(1,10):
		var l = file.get_line()
		for j in range(0,9):
			if l[j]!='x':
				toggle_number_in_cell(int(l[j]), Vector2i(j+1,i))
