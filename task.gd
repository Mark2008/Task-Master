extends GraphNode
class_name Task

@onready var title_node: LineEdit = $PanelContainer/MarginContainer/VBoxContainer/MarginContainer/Title
@onready var description_node: TextEdit = $PanelContainer/MarginContainer/VBoxContainer/Description
@onready var time_node: LineEdit = $PanelContainer/MarginContainer/VBoxContainer/HBoxContainer/Time
@onready var eta_node: Label = $PanelContainer/MarginContainer/VBoxContainer/ETA


var o_inorder: int = 0
var o_next: Array[Task] = []
var o_eta: float = 0


var _title: String = "":
	get():
		if title_node.text.is_empty():
			return "Untitled"
		return title_node.text
	#set(new_title):
		#title_node.text = new_title

var description: String = "":
	get():
		return description_node.text
	#set(new_description):
		#description_node.text = new_description
		
var time: float = 1.0

func _ready() -> void:
	set_slot(0, true, 0, Color(0.8, 0.5, 1, 0.8), true, 0, Color(0.8, 0.5, 1, 0.8))
	
	title_node.text_submitted.connect(_on_title_node_text_submitted)
	
	time_node.focus_exited.connect(_on_time_node_focus_exited)
	time_node.text_submitted.connect(_on_time_node_text_submitted)

func update_eta() -> void:
	eta_node.text = "start time: " + str(o_eta - time)

func _on_title_node_text_submitted(_new_text: String):
	title_node.release_focus()

func _on_time_node_focus_exited():
	if time_node.text.is_valid_float():
		time = float(time_node.text)
		
	else:
		time_node.text = str(time)
		
func _on_time_node_text_submitted(_new_text: String):
	time_node.release_focus()
