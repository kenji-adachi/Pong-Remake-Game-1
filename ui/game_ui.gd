extends Control

var playerScore = 0
var aiScore = 0

signal endGameButtonPressed

@onready var playerScoreLabel = $PlayerScore
@onready var aiScoreLabel = $AIScore

func playerScored():
		playerScore += 1
		updateScores()
		
		
func aiScored():
		aiScore += 1
		updateScores()

func resetScores():
	playerScore = 0
	aiScore = 0
	updateScores()

func updateScores():
	playerScoreLabel.text = str(playerScore)
	aiScoreLabel.text = str(aiScore)
	
func hideGameOverUi():
	$GameOverUI.hide()
	
func showGameOverUi():
	$GameOverUI.show()
	
func gameOverResults(gameResult):
	$GameOverUI/GameResultLabel.text = gameResult


func _on_game_over_button_pressed():
	endGameButtonPressed.emit()
