extends Control


signal startGame
signal quitGame




func _on_button_pressed():
	startGame.emit()


func _on_button_2_pressed():
	quitGame.emit()
