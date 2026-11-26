class_name  Set
extends Node

@export var elements := []

func remove(elem):
	if elements.has(elem):
		elements.erase(elem)
	
func add(elem):
	if not elements.has(elem):
		elements.append(elem)
		elements.sort()
	
func has(elem) -> bool:
	return elements.has(elem)
			
func toggle(elem):
	if has(elem):
		remove(elem)
	else:
		add(elem)
		
func size() -> int:
	return elements.size()

func sure():
	if elements.size()==1:
		return elements[0]
	else: return false
	
func empty() -> bool:
	return elements.size() == 0

func clear():
	elements = []
	
func difference(s : Set):
	for element in elements:
		if s.has(element):
			remove(element)
			
func equal_to(s : Set):
	return elements==s.elements
