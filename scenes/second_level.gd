extends Node2D
@onready var win_label = $UI/WinLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_fall_zone_body_entered(body):
	if body.name == "GreenShip":
		restart_level()

func restart_level():
	get_tree().reload_current_scene()


func _on_destination_zone_body_entered(body: Node2D) -> void:
	if body.name == "GreenShip":
		show_win_screen()

func show_win_screen():

	win_label.visible = true


func _on_wall_body_entered(body: Node2D) -> void:
	get_tree().reload_current_scene()
