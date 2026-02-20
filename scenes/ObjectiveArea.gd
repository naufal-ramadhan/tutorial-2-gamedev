extends Area2D

func _on_ObjectiveArea_body_entered(body: RigidBody2D):
	if (body.name == "BlueShip"):
		print("Reached objective! Onto the next level...")
		get_tree().change_scene_to_file("res://scenes/second_level.tscn")
