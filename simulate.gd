extends Button

@onready var graph_edit: GraphEdit = $"../../../GraphEdit"
@onready var process_label: RichTextLabel = $"../../../MarginContainer2/VBoxContainer/ProcessLabel"


func _ready() -> void:
	pressed.connect(_on_pressed)
	
func _on_pressed() -> void:	
	var tasks: Array[Task] = []
	for node in graph_edit.get_children():
		if node is Task:
			tasks.append(node)
	
	# 초기화하기
	for task in tasks:
		task.o_inorder = 0
		task.o_next.clear()
	
	for connection in graph_edit.connections:
		var from_node: Task = graph_edit.get_node(NodePath(connection["from_node"]))
		var to_node: Task = graph_edit.get_node(NodePath(connection["to_node"]))
		
		to_node.o_inorder += 1
		from_node.o_next.append(to_node)
	
	## 알고리즘 구현
	# inorder가 0인 노드 = 시작하는 노드 찾기
	var queue: Array[Task] = []
	for task in tasks:
		task.o_eta = 0
		if task.o_inorder == 0:
			task.o_eta = task.time
			queue.append(task)
	
	while not queue.is_empty():
		var front: Task = queue.pop_front()
		
		for next in front.o_next:
			next.o_eta = max(next.o_eta, front.o_eta + next.time)
			next.o_inorder -= 1
			if next.o_inorder == 0:
				queue.push_back(next)
	
	for task in tasks:
		task.update_eta()
		
	tasks.sort_custom(task_comp)
	var result := ""
	for task in tasks:
		if not result.is_empty():
			result += " > "
		result += task._title
		
	process_label.text = result
	
func task_comp(t1: Task, t2: Task) -> bool:
	return t1.o_eta < t2.o_eta
