extends Node


func _ready() -> void:
	pass




func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is Player:
		# get_tree().reload_current_scene()
		get_tree().call_deferred("reload_current_scene")
