extends Control
@onready var highlight: Polygon2D = $"../Backbutton/Highlight"
@onready var backbutton: Sprite2D = $Backbutton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	backbutton.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func show_button():
	if highlight.visible:
		show()
		backbutton.show()


func _on_backbutton_mouse_exited() -> void:
		hide()
		backbutton.hide()
