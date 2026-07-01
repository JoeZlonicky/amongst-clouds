class_name Storm
extends Node2D


signal struck

const LIGHTNING = preload("res://content/lightning/lightning.tscn")

@export var width: float = 1600

@onready var timer: Timer = $Timer


func start() -> void:
	timer.start()


func stop() -> void:
	timer.stop()


func spawn_lightning() -> void:
	var lightning = LIGHTNING.instantiate() as Lightning
	add_child(lightning)
	
	lightning.position = Vector2.RIGHT * randf_range(-width, width)
	lightning.struck.connect(_on_lightning_struck)


func _on_lightning_struck() -> void:
	struck.emit()


func _on_timer_timeout() -> void:
	spawn_lightning()
