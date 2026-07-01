class_name Lightning
extends Area2D


signal struck

var move_speed: float = 1600

func _physics_process(delta: float) -> void:
	position += Vector2.DOWN * move_speed * delta


func _on_body_entered(body: Node2D) -> void:
	struck.emit()


func _on_free_timer_timeout() -> void:
	queue_free()
