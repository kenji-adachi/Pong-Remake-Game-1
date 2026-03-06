extends RigidBody2D


@export_range(0, 100000) var ballSpeed = 300
@export var ballAcceleration = 1

@onready var hitSfx = $AudioStreamPlayer2D

var previousCollider = null


func _ready():
	var startVector = Vector2(-1, randf_range(-0.3, -0.5))
	startBall(startVector)
	linear_damp = 0.0
	lock_rotation = true
	
	
	
func startBall(directionVector: Vector2):
	linear_velocity = directionVector * ballSpeed
	
	
func _physics_process(delta):
	#print(linear_velocity.length())
	var incrementalSpeedVector = linear_velocity * (ballAcceleration / 100.0) * delta
	constant_force = incrementalSpeedVector
	var collider = move_and_collide(linear_velocity * delta)
	if collider:
		if collider.get_collider_id() != previousCollider:
			previousCollider = collider.get_collider_id()
			hitSfx.play()
