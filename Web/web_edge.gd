@tool
extends Node2D
class_name WebEdge


@export var start_node: WebNode:
	set(value):
		start_node = value
		update_line()
		
@export var end_node: WebNode:
	set(value):
		end_node = value
		update_line()


func update_line():
	if not start_node or not end_node:
		return
	
	$Line2D.points = [
		start_node.global_position,
		end_node.global_position
	]
	
	print_debug("line updated! - %s , %s" % [start_node.global_position, end_node.global_position])
	print_debug($Line2D.points)





# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	update_line()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
