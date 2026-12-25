extends Control

@onready var dialoguebox: Sprite2D = $Dialoguebox
@onready var profile_picture_aly: Sprite2D = $Dialoguebox/Innerbox/ProfilePictureAly
@onready var profile_picture_np: Sprite2D = $Dialoguebox/Innerbox/ProfilePictureNP
@onready var dialogue_name_aly: Label = $"Dialoguebox/Innerbox/DialogueName ALY"
@onready var dialogue_name_norma_person_543l: Label = $"Dialoguebox/Innerbox/DialogueName NormaPerson543l"
@onready var dialogue_text: Label = $Dialoguebox/Innerbox/DialogueText

var dialogue_lines = []
var current_line = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()


func start_dialogue(person, lines):
	if lines.is_empty():
		return
	
	dialogue_lines = lines
	current_line = 0
	
	set_person(person)
	
	show()
	dialogue_text.text = dialogue_lines[current_line]
	
func set_person(person):
	dialogue_name_aly.visible = person == dialogue_name_aly.text
	dialogue_name_norma_person_543l.visible = person == dialogue_name_norma_person_543l.text
	
	profile_picture_aly.visible = dialogue_name_aly.visible
	profile_picture_np.visible = dialogue_name_norma_person_543l.visible
	
func next_line():
	current_line += 1
	
	if current_line >= dialogue_lines.size():
		hide()
		return
	else:
		dialogue_text.text = dialogue_lines[current_line]
		

func _input(event):
	if not visible:
		return
	
	if event is InputEventKey or event is InputEventMouseButton:
		if event.pressed and not event.is_echo():
			next_line()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
