extends Node

@onready var pause_panel = %pause_panel

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		if get_tree().paused:
			_resume()
		else:
			_pause()

func _pause() -> void:
	get_tree().paused = true
	pause_panel.show()

func _resume() -> void:
	pause_panel.hide()
	get_tree().paused = false

func _on_resume_pressed() -> void:
	_resume()

func _on_go_to_main_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu/main_menu.tscn")
