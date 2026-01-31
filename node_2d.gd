extends Node

var spawner=preload("res://scenes/core/spawner.tscn")
func _on_ready() -> void:
	var s=spawner.instantiate()
	add_child(s)
	
	pass # Replace with function body.
