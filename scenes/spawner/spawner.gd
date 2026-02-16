extends Node


@export var platform_scenes: Array[PackedScene] = [
		preload("res://scenes/plat_form/plat_form_bouncer.tscn"),
		preload("res://scenes/plat_form/plat_form_ice_island.tscn"),
		preload("res://scenes/plat_form/plat_form_island.tscn"),
		]

const OFFSET_UP: Vector2 = Vector2(1.5,4.5)
const OFFSET_SIDE: Vector2 = Vector2(1.7,3.7)


func get_random_offset(offset_range: Vector2) -> float:
	if randf() < 0.5:
		return randf_range(-offset_range.y,-offset_range.x)
	else:
		return randf_range(offset_range.x,offset_range.y)

func _enter_tree() -> void:
	
	Signalhub.create_next_platform.connect(_on_plat_form_create_next_platform)


func spawn_platform(pre_platform_pos: Vector3) -> void:
	var new_platform: PlatForm = platform_scenes.pick_random().instantiate()
	var new_y: float = randf_range(OFFSET_UP.x,OFFSET_UP.y)
	var new_x: float = get_random_offset(OFFSET_SIDE)
	var new_z: float = get_random_offset(OFFSET_SIDE)
	new_platform.position = pre_platform_pos + Vector3(new_x,new_y,new_z)
	add_child(new_platform)
	# new_platform.create_next_platform.connect(_on_plat_form_create_next_platform)


func _on_plat_form_create_next_platform(pre_platform_pos: Vector3) -> void:
	spawn_platform(pre_platform_pos)
