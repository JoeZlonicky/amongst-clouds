class_name Tutorial
extends Area2D


signal finished

var active: bool = true

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_body_entered(body: Node2D) -> void:
	if not active:
		return
	
	active = false
	animation_player.play("fade_out")
	finished.emit()
