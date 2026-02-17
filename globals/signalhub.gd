extends Node


signal create_next_platform(pre_platform_pos: Vector3)


signal update_score(best_height: float)


func emit_create_next_platform(pre_platform_pos: Vector3) -> void:
	create_next_platform.emit(pre_platform_pos)


func emit_update_score(best_height: float) -> void:
	update_score.emit(best_height)
