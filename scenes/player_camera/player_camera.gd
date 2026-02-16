extends Camera3D


@export var buffer: Vector3 = Vector3(0,5,10)

var base_position: Vector3


func _enter_tree() -> void:
	Signalhub.create_next_platform.connect(move_player_camera)


func _ready() -> void:
	base_position = position


func move_player_camera(pre_platform_pos: Vector3) -> void:
	var target_position = pre_platform_pos + buffer
	# 2. 创建Tween节点，实现平滑移动
	var tween = create_tween()
	tween.tween_property(self, "position", target_position,1)
