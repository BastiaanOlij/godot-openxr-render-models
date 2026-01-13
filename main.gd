extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready():
	var openxr_interface: OpenXRInterface = XRServer.find_interface("OpenXR")
	if openxr_interface:
		# We need to adjust our motion range to conform to controller.
		# Note: not all XR runtimes support this OpenXR extension.
		openxr_interface.set_motion_range(OpenXRInterface.HAND_LEFT, OpenXRInterface.HAND_MOTION_RANGE_CONFORM_TO_CONTROLLER)
		openxr_interface.set_motion_range(OpenXRInterface.HAND_RIGHT, OpenXRInterface.HAND_MOTION_RANGE_CONFORM_TO_CONTROLLER)
