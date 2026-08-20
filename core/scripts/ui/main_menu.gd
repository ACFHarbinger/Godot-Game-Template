extends Control
## Placeholder main-menu controller — proves the scene tree, autoload, and
## export pipeline are wired together end to end. Replace with real UI.


func _ready() -> void:
	%StartButton.pressed.connect(_on_start_pressed)
	%StatusLabel.text = "GameSession phase: %s" % GameSession.current_phase


func _on_start_pressed() -> void:
	GameSession.set_phase("playing")
	%StatusLabel.text = "GameSession phase: %s" % GameSession.current_phase
