extends Sprite2D
@onready var latch: Area2D = $"../Latch"
@onready var collision_polygon_2d: CollisionPolygon2D = $"../Latch/CollisionPolygon2D"
@onready var highlight_4: Polygon2D = $"../Latch/Highlight4"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var main = get_tree().current_scene

	if main.starting_room_changed:
		texture = load("res://scenes/With Latch Background.png")
		latch.show()
		collision_polygon_2d.show()
		highlight_4.show()
		await get_tree().create_timer(1.0).timeout
		collision_polygon_2d.set_deferred("disabled", false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
