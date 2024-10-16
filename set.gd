class_name  Set
extends Node

@export var elements := {}

func remove(elem):
	if elements.has(elem):
		elements.erase(elem)
	
func add(elem):
	elements[elem]=true
	
func has(elem) -> bool:
	return elements.keys().has(elem)
			
func toggle(elem):
	if has(elem):
		remove(elem)
	else:
		add(elem)
		
func size() -> int:
	return elements.keys().size()

func sure():
	if size()==1:
		return elements.keys()[0]
	else: return false
	
func empty() -> bool:
	return size()==0

func clear():
	elements = {}
