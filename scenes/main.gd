extends Node2D

@onready var viewpaper: Control = $UI/Viewpaper
@onready var dialoguescene: Control = $UI/Dialoguescene
@onready var rooms: Node2D = $Rooms
@onready var transition: ColorRect = $UI/Transition
@onready var footsteps: AudioStreamPlayer2D = $Footsteps
@onready var polaroid: Control = $UI/Polaroid
@onready var foundnothing: Control = $UI/Foundnothing
@onready var foundkey: Control = $UI/foundkey
@onready var foundkeyfr: Control = $UI/foundkeyfr
@onready var backbutton: Sprite2D = $UI/BackButton/BackButtonsss/Backbutton
@onready var Backbutton: Area2D = $UI/BackButton/Backbutton
@onready var needkey: Control = $UI/needkey
@onready var masterkey: Control = $UI/Masterkey
@onready var incorrect_password: Control = $"UI/Incorrect Password"

var lightbulb = 0
var key = 0
var dialogueoption = 0
var completekey = 0
var arcade_completed: bool = false
var starting_room_changed: bool = false
var Aly_dialogue_complete: bool = false

var transitiontime = false
# Called when the node enterss the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if rooms.get_child_count() > 0:
		var current_room = rooms.get_child(0)
		
		Backbutton.visibilitys = current_room.scene_file_path != "res://scenes/starting_room.tscn"
		backbutton.visible = current_room.scene_file_path != "res://scenes/starting_room.tscn"
		
		if transitiontime:
			Backbutton.visible = false
		else:
			Backbutton.visible = current_room.scene_file_path != "res://scenes/starting_room.tscn"

func show_dialogue(speaker, lines):
	if not dialoguescene.visible:
		dialoguescene.start_dialogue(speaker, lines)
		
func show_key():
	if not foundkey.visible:
		foundkey.show_key()
		
func incorrect():
	if not incorrect_password.visible:
		incorrect_password.incorrect()
		
func show_need():
	if not needkey.visible:
		needkey.need_key()
		
func master_key():
	if not masterkey.visible:
		masterkey.master_key()
		Aly_dialogue_complete = true
		
		
func found_key():
	if not foundkeyfr.visible:
		foundkeyfr.found_key()
		
func show_paper():
	if not viewpaper.visible:
		viewpaper.show_paper()
		
func show_nothing():
	if not foundnothing.visible:
		foundnothing.show_nothing()
		
func show_polaroid():
	if not polaroid.visible:
		polaroid.show_polaroid()
		polaroid.hide_polaroid2()

func show_polaroid3():
	if not polaroid.visible:
		polaroid.show_polaroid3()
		polaroid.hide_polaroid3()
		
func show_polaroid2():
	if not polaroid.visible:
		polaroid.show_polaroid2()
		polaroid.hide_polaroid()

func show_polaroid4():
	if not polaroid.visible:
		polaroid.show_polaroid4()
		polaroid.hide_polaroid4()
		
func change_room(destination: PackedScene):
	if transitiontime == true:
		return
	
	transitiontime = true
	_switch_room.call_deferred(destination)

func _switch_room(destination: PackedScene):
	transition.modulate.a = 0.0
	transition.show()
	
	var tween = create_tween()
	tween.tween_property(transition, "modulate:a", 1.0, 0.0)
	await tween.finished
	
	if footsteps.stream != null:
		footsteps.play()
		await footsteps.finished
	else:
		await get_tree().create_timer(1.0).timeout
	
	for room in rooms.get_children():
		rooms.remove_child(room)
		room.queue_free()
		
	var new_room = destination.instantiate()
	rooms.add_child(new_room)
	
	tween = create_tween()
	tween.tween_property(transition, "modulate:a", 0.0, 0.4)
	await tween.finished
	
	transition.hide()
	transitiontime = false
	
