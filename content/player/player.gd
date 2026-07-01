extends CharacterBody2D


const acceleration: float = 2400
const max_speed: float = 1200


func _physics_process(delta: float) -> void:
	var move_input: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	velocity = velocity.move_toward(move_input * max_speed, acceleration * delta)
	move_and_slide()
