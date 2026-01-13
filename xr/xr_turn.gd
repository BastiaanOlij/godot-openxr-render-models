class_name XRTurn
extends Node

## XRTurn is a node you can add to an XRController3D node and will
## turn the player around the camera position based on controller input.

## Action in action map to use for turning input.
@export var turn_action: String = "movement"

## Maximum speed at which we turn.
@export_range(1.0, 90.0, 1.0, "radians_as_degrees", "suffix:°/s") var turn_speed: float = deg_to_rad(90.0)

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

	var offset: Vector3 = _origin.global_basis * (_camera.position * Vector3(1.0, 0.0, 1.0))
	var input: Vector2 = _controller.get_vector2(turn_action)
	var t: Transform3D = \
		Transform3D(Basis(), offset) * \
		Transform3D(Basis(_origin.global_basis.y, -input.x * turn_speed * delta), Vector3()) * \
		Transform3D(Basis(), -offset)

	_origin.global_transform = _origin.global_transform * t
