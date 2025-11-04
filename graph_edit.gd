extends GraphEdit

func _ready() -> void:
	connection_request.connect(_on_connection_request)
	
func _on_connection_request(from_node: StringName, from_port: int, to_node: StringName, to_port: int):
	print('connect ', from_port, ' ', to_port)
	if is_node_connected(from_node, from_port, to_node, to_port):
		disconnect_node(from_node, from_port, to_node, to_port)
	else:
		connect_node(from_node, from_port, to_node, to_port)
