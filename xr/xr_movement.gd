class_name XRMovement
extends Node

## XRMovement is a node you can add to an XRController3D node and will
## move the player based on controller input.
## Note that it does NOT react to physics! You can walk through walls.

## Action in action map to use for movement input.
@export var move_action: String = "movement"

## Maximum move speed.
@export_range(1.0, 50.0, 0.1, "suffix:m/s") var move_speed: float = 2.5

var _origin: XROrigin3D
var _camera: XRCamera3D
var _controller: XRController3D


# Get the origin this node has as an ancestor.
func _get_origin() -> XROrigin3D:
	var parent: Node = get_parent()
	while parent:
		if parent is XROrigin3D:
			return parent

		parent = parent.get_parent()
	return null


# Get the camera for the given origin node.
func _get_camera(origin: XROrigin3D) -> XRCamera3D:
	if not origin:
		return null

	for child in origin.get_children():
		if child is XRCamera3D:
			return child
	return null


# Get the controller this node has as an ancestor.
func _get_controller() -> XRController3D:
	var parent: Node = get_parent()
	while parent:
		if parent is XRController3D:
			return parent

		parent = parent.get_parent()
	return null


# Called when the node enters the scene tree for the first time.
func _ready():
	_origin = _get_origin()
	_camera = _get_camera(_origin)
	_controller = _get_controller()


# Called every physics frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	if not _origin or not _camera or not _controller:
		return

	var orientation: Basis = _camera.basis
	var input: Vector2 = _controller.get_vector2(move_action)
	var movement: Vector3 = \
		(orientation.x * Vector3(1.0, 0.0, 1.0)).normalized() * input.x + \
		(orientation.z * Vector3(1.0, 0.0, 1.0)).normalized() * -input.y

	# Note, we just move, ignore collisions, keeping it simple!
	movement = _origin.global_basis * (movement * move_speed * delta)
	_origin.global_position += movement
