extends Node
## Global session autoload — the one singleton this template ships with.
##
## Real games accumulate several autoloads (settings, audio bus, save system,
## input remapping...). This one exists only so `project.godot`'s [autoload]
## section and the placeholder scenes have something real to reference; split
## it apart once you have more than one concern living here.

signal phase_changed(new_phase: String)

var current_phase: String = "menu"


func set_phase(next_phase: String) -> void:
	if next_phase == current_phase:
		return
	current_phase = next_phase
	phase_changed.emit(current_phase)
