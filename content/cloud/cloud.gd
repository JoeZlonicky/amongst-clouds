extends Sprite2D


var move_speed: float = 400

func _ready() -> void:
	scale = Vector2(randf_range(0.5, 2.0), randf_range(0.5, 0.8))
	modulate.a = randf_range(0.2, 0.6)


func _physics_process(delta: float) -> void:
	position += Vector2.DOWN * move_speed * delta


func _on_free_timer_timeout() -> void:
	queue_free()
