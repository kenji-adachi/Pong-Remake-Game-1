extends CharacterBody2D


var ballPositionY = 0.0
@export var paddleSpeed = 300.0
@export var deadzone = 50

func _physics_process(delta):
	move_and_slide()
	await get_tree().create_timer(0.3).timeout
	if abs(ballPositionY - position.y + 50.0) > deadzone:
		if ballPositionY > 75 and ballPositionY < 575:
			if ballPositionY < position.y + 50:
				moveUp()
			elif ballPositionY > position.y + 50:
				moveDown()
	

func setBallPosition(ballY):
	ballPositionY = ballY

func moveUp():
	velocity.y = -paddleSpeed
	
func moveDown():
	velocity.y = paddleSpeed
