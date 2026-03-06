extends Node2D

signal mouseOut
signal mouseIn

signal playerGoal
signal aiGoal

func _on_area_2d_mouse_entered():
	mouseOut.emit()


func _on_area_2d_mouse_exited():
	mouseIn.emit()


func _on_left_goal_body_entered(body):
	playerGoal.emit()
	


func _on_right_goal_body_entered(body):
	aiGoal.emit()
