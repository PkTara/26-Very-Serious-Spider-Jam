extends Node2D
class_name WebManager

@onready var WebNode = preload("res://Web/WebNode.tscn")
@onready var WebEdge = preload("res://Web/WebEdge.tscn")




func create_node(pos: Vector2) -> WebNode:
	var node = WebNode.instantiate()
	$Nodes.add_child(node)
	node.global_position = pos
	return node

func connect_nodes(a: WebNode, b: WebNode):
	var edge = WebEdge.instantiate()

	edge.start_node = a
	edge.end_node = b

	$Edges.add_child(edge)

	a.connected_edges.append(edge)
	b.connected_edges.append(edge)

func _ready() -> void:
	var a = create_node(Vector2(0,0))
	var b = create_node(Vector2(150,0))
	
	connect_nodes(a, b)
	
 
