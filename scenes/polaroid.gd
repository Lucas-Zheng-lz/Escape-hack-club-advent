extends Control
@onready var sprite_2d: Sprite2D = $Sprite2D/Sprite2D
@onready var label: Label = $Label
@onready var sprite_2d_2: Sprite2D = $Sprite2D2
@onready var label_2: Label = $Label2
@onready var sprite_2d_3: Sprite2D = $Sprite2D3
@onready var label_3: Label = $Label3
@onready var sprite_2d_4: Sprite2D = $Sprite2D4
@onready var label_4: Label = $Label4


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite_2d.hide()
	label.hide()
	sprite_2d_2.hide()
	label_2.hide()
	sprite_2d_3.hide()
	label_3.hide()
	sprite_2d_4.hide()
	label_4.hide()
	
	hide()

func hide_polaroid():
	sprite_2d.hide()
	label.hide()
	sprite_2d_3.hide()
	label_3.hide()
	sprite_2d_4.hide()
	label_4.hide()
	
func hide_polaroid2():
	sprite_2d_2.hide()
	label_2.hide()
	sprite_2d_3.hide()
	label_3.hide()
	sprite_2d_4.hide()
	label_4.hide()

func hide_polaroid3():
	sprite_2d.hide()
	label.hide()
	sprite_2d_2.hide()
	label_2.hide()
	sprite_2d_4.hide()
	label_4.hide()
	
func hide_polaroid4():
	sprite_2d.hide()
	label.hide()
	sprite_2d_2.hide()
	label_2.hide()
	sprite_2d_3.hide()
	label_3.hide()
	
func show_polaroid4():
	show()
	sprite_2d_4.show()
	label_4.show()
	
func show_polaroid2():
	show()
	sprite_2d_2.show()
	label_2.show()
	
func show_polaroid3():
	show()
	sprite_2d_3.show()
	label_3.show()
	

func show_polaroid():
	show()
	sprite_2d.show()
	label.show()



func _input(event):
	if not visible:
		return
	
	if event is InputEventKey or event is InputEventMouseButton:
		if event.pressed and not event.is_echo():
			hide()
			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
