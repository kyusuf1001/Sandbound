extends Control


func _on_play_button_pressed() -> void:
	Fader.fade_out("res://Scenes/StoryLine/StoryLine.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()
