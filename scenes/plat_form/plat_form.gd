extends Node3D
class_name PlatForm


# signal create_next_platform(pre_platform_pos: Vector3)

var rang_time: float = 0.0
var rang_time_from: float = 2.0
var rang_time_to: float = 10.0

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var player_detect: Area3D = $PlayerDetect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rang_time = randf_range(rang_time_from,rang_time_to)


func _on_player_detect_body_entered(body: Node3D) -> void:
	if body is Player:
		player_detect.body_entered.disconnect(
			_on_player_detect_body_entered
		)
		# create_next_platform.emit(position)
		Signalhub.emit_create_next_platform(position)
		await get_tree().create_timer(rang_time).timeout
		animation_player.play("plat_form_queue_free")
