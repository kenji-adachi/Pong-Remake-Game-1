extends Node2D

@onready var playerPaddle = $PlayerPaddle
@onready var npcPaddle = $NpcPaddle
@onready var npcPaddle2 = $NpcPaddleMenuOnly
@onready var ballSpawnLocation = $ballSpawnPoint
@onready var playerPaddleStartPos = $playerPaddleStartPosition
@onready var aiPaddleStartPos = $aiPaddleStartPosition
@onready var ui = $GameUI
@onready var mainMenu = $MainMenu
const ballScene = preload("res://core/GameBall.tscn")
var ball : Object
var ballYPosition = 0
var playerScore = 0
var aiScore = 0
var mainMenuMode = true
var stopAiMovement = false

func _ready():
	spawnBall()
	ballYPosition = ball.position.y
	ui.hide()
	ui.hideGameOverUi()
	mainMenu.show()
	

func _on_play_area_mouse_in():
	playerPaddle.setCollideCheck(false)


func _on_play_area_mouse_out():
	playerPaddle.setCollideCheck(true)


func _physics_process(delta):
	if ball:
		ballYPosition = ball.position.y
	if not stopAiMovement:
		npcPaddle.setBallPosition(ballYPosition)
		npcPaddle2.setBallPosition(ballYPosition)

func spawnBall():
	ball = ballScene.instantiate()
	ball.position = ballSpawnLocation.position
	add_child(ball)


func _on_play_area_ai_goal():
	if not mainMenuMode:
		ui.playerScored()
		playerScore += 1
	ball.queue_free()
	if playerScore == 5:
		gameEnd("player")
	else:
		await get_tree().create_timer(1).timeout
		spawnBall()


func _on_play_area_player_goal():
	if not mainMenuMode:
		ui.aiScored()
		aiScore += 1
	ball.queue_free()
	if aiScore == 5:
		gameEnd("ai")
	else:
		await get_tree().create_timer(1).timeout
		spawnBall()


func _on_main_menu_start_game():
	mainMenuMode = false
	ball.queue_free()
	mainMenu.hide()
	ui.show()
	npcPaddle2.position.x -= 50
	playerPaddle.position.y = npcPaddle.position.y
	playerPaddle.show()
	await get_tree().create_timer(1).timeout
	spawnBall()
	

	

func _on_main_menu_quit_game():
	get_tree().quit()

func gameEnd(winner):
	if winner == "player":
		ui.gameOverResults("WIN")
	elif winner == "ai":
		ui.gameOverResults("LOSE")
	ui.showGameOverUi()

func _on_game_ui_end_game_button_pressed():
	mainMenuMode = true
	playerScore = 0
	aiScore = 0
	ui.resetScores()
	ui.hideGameOverUi()
	mainMenu.show()
	ui.hide()
	playerPaddle.hide()
	npcPaddle2.position.x += 50
	npcPaddle2.position.y = playerPaddle.position.y
	npcPaddle2.show()
	spawnBall()
