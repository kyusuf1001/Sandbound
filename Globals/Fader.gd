extends AnimationPlayer

@onready var fade: ColorRect = $Fade

func _ready() -> void:
	fade.hide()

func fade_out(scenename: String) -> void:
	fade.show()
	play("fade")
	await animation_finished

	get_tree().change_scene_to_file(scenename)
	await get_tree().process_frame

	play("fadeout")
	await animation_finished
	fade.hide()
