extends Node2D

@onready var dialoguescene: Control = $UI/Dialoguescene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func show_dialogue(speaker, lines):
	if not dialoguescene.visible:
		dialoguescene.start_dialogue(speaker, lines)
