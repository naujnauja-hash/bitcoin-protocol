extends CharacterBody3D
class_name MissBunnyVisual

@export var animation_tree: AnimationTree
@export var move_speed := 1.45
@export var acceleration := 5.0
@export var turn_rate := 5.0

var target_position := Vector3.ZERO
var has_target := false

func _ready() -> void:
    if animation_tree:
        animation_tree.active = true

func set_destination(position: Vector3) -> void:
    target_position = position
    has_target = true

func stop() -> void:
    has_target = false
    velocity.x = 0.0
    velocity.z = 0.0

func _physics_process(delta: float) -> void:
    var direction := Vector3.ZERO
    if has_target:
        direction = target_position - global_position
        direction.y = 0.0
        if direction.length() < 0.15:
            stop()
        else:
            direction = direction.normalized()

    var desired := direction * move_speed
    velocity.x = move_toward(velocity.x, desired.x, acceleration * delta)
    velocity.z = move_toward(velocity.z, desired.z, acceleration * delta)

    if direction.length_squared() > 0.001:
        rotation.y = rotate_toward(rotation.y, atan2(direction.x, direction.z), turn_rate * delta)

    move_and_slide()
