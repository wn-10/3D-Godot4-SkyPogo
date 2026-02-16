extends Node


signal create_next_platform(pre_platform_pos: Vector3)


func emit_create_next_platform(pre_platform_pos: Vector3) -> void:
	create_next_platform.emit(pre_platform_pos)
