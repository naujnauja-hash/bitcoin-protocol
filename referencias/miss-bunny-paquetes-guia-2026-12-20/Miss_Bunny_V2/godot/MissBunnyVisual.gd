extends CharacterBody3D
class_name MissBunnyVisual

@export var animation_tree: AnimationTree
@export var move_speed: float = 1.45
@export var acceleration: float = 5.0
@export var turn_rate: float = 5.0
@export var gravity: float = 24.0

var destination := Vector3.ZERO
var has_destination := false

func _ready() -> void:
    if animation_tree:
        animation_tree.active = true

func move_to(world_position: Vector3) -> void:
    destination = world_position
    has_destination = true

func halt() -> void:
    has_destination = false

func _physics_process(delta: float) -> void:
    var direction := Vector3.ZERO
    if has_destination:
        direction = destination - global_position
        direction.y = 0.0
        if direction.length() < 0.12:
            halt()
        else:
            direction = direction.normalized()

    var target_velocity := direction * move_speed
    velocity.x = move_toward(velocity.x, target_velocity.x, acceleration * delta)
    velocity.z = move_toward(velocity.z, target_velocity.z, acceleration * delta)
    if direction.length_squared() > 0.001:
        var desired_yaw := atan2(direction.x, direction.z)
        rotation.y = rotate_toward(rotation.y, desired_yaw, turn_rate * delta)

    if not is_on_floor():
        velocity.y -= gravity * delta
    else:
        velocity.y = 0.0
    move_and_slide()

    if animation_tree:
        animation_tree.set("parameters/conditions/moving", has_destination)
        animation_tree.set("parameters/conditions/idle", not has_destination)
