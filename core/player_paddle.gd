extends CharacterBody2D

@export_enum("Mouse", "Keyboard") var Movement_Mode = "Mouse"
@export var paddleSpeed = 500

var Colliding = false

func _input(event):
	if event is InputEventMouseMotion and Movement_Mode == "Mouse" and not Colliding:
			position.y = event.position.y - 50
	if event is InputEventKey and Movement_Mode == "Keyboard":
		if event.is_action_pressed("down"):
			moveDown()
		if event.is_action_pressed("up"):
			moveUp()
		if event.is_action_released("down"):
			stopMovement()
		if event.is_action_released("up"):
			stopMovement()
func _physics_process(delta):
	move_and_slide()

func setCollideCheck(check: bool):
	Colliding = check

func moveUp():
	velocity.y = -paddleSpeed
	
func moveDown():
	velocity.y = paddleSpeed
	
func stopMovement():
	velocity.y = 0
