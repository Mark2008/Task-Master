extends Button

@onready var graph_edit: GraphEdit = $"../../../GraphEdit"

var task_scene: PackedScene = preload("res://task.tscn")

func _ready() -> void:
	pressed.connect(_on_pressed)
	
func _on_pressed() -> void:
	var task = task_scene.instantiate()
	graph_edit.add_child(task)
