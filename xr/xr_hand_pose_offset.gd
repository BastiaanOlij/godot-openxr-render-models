class_name XRHandPoseOffset3D
extends Node3D

## HandOffset is a node that will apply the offset between an action pose,
## and our hand tracking skeleton node.
## It will also hide itself if tracking is not supported.

var _controller: XRController3D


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
	_controller = _get_controller()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if not _controller:
		visible = false
		return

	var hand_tracker_name: String = ""
	if _controller.tracker == "left_hand":
		hand_tracker_name = "/user/hand_tracker/left"
	elif _controller.tracker == "right_hand":
		hand_tracker_name = "/user/hand_tracker/right"
	else:
		visible = false
		return

	var hand_tracker: XRHandTracker = XRServer.get_tracker(hand_tracker_name)
	if not hand_tracker or not hand_tracker.has_tracking_data:
		visible = false
		return

	var pose : XRPose = hand_tracker.get_pose("default")
	var hand_transform: Transform3D = pose.get_adjusted_transform()

	visible = true
	transform = _controller.transform.inverse() * hand_transform
