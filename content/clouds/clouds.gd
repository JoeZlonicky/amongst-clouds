class_name Clouds
extends Node2D


const CLOUD = preload("res://content/cloud/cloud.tscn")

@export var width: float = 1600

@onready var timer: Timer = $Timer


func start() -> void:
	timer.start()


func spawn_cloud() -> void:
	var cloud = CLOUD.instantiate() as Node2D
	add_child(cloud)
	
	cloud.position = Vector2.RIGHT * randf_range(-width, width)


func _on_timer_timeout() -> void:
	spawn_cloud()
	timer.wait_time = randf_range(0.1, 1.0)
