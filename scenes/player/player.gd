extends CharacterBody3D
class_name Player


const GRAVITY: float = 10.0
const JUMP_FORCE: float = 10.0
const ROTATION_SPEED: float = 5.0
const MOVE_SPEED: float = 5.0

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var land: AudioStreamPlayer3D = $Land


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _physics_process(delta: float) -> void:
	handle_gravity(delta)
	move_and_slide()
	
	handle_animation()
	
	handle_move(delta)


func handle_gravity(delta: float) -> void:
	if not is_on_floor():
		# 只要悬空，就持续附加重力影响
		velocity.y -= GRAVITY * delta
	else:
		land.play()


func handle_animation() -> void:
	animation_player.play("jump" if velocity.y > 0 else "fall")
	


func handle_move(delta: float) -> void:
	if Input.is_action_pressed("ui_left"):
		rotate_y(ROTATION_SPEED * delta)
	if Input.is_action_pressed("ui_right"):
		rotate_y(-ROTATION_SPEED * delta)
	if Input.is_action_pressed("ui_up"):
		translate_object_local(Vector3.BACK * MOVE_SPEED * delta)
