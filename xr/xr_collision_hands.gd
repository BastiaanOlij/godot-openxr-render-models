class_name XRCollisionHands3D
extends AnimatableBody3D

## CollisionHands3D is a node that follows an XRNode3D but is able to
## interact with physics objects to prevent your hands from going through walls.

# Called when the node enters the scene tree for the first time.
func _ready():
	# Make sure these are set correctly.
	top_level = true
	sync_to_physics = false
	process_physics_priority = -90


# Called every physics frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta):
	# Follow our parent node around.
	var dest_transform = get_parent().global_transform

	# We just apply rotation for this example.
	global_basis = dest_transform.basis

	# Attempt to move to where our tracked hand is.
	move_and_collide(dest_transform.origin - global_position)
