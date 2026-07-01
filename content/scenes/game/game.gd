extends Node2D

@onready var tutorial: Tutorial = $Tutorial
@onready var typed_label: TypedLabel = $TypedLabel
@onready var storm_duration: Timer = $StormDuration
@onready var time_before_storm: Timer = $TimeBeforeStorm

@onready var time_before_typing: Timer = $TimeBeforeTyping
@onready var time_between_types: Timer = $TimeBetweenTypes
@onready var time_after_typing: Timer = $TimeAfterTyping
@onready var lightning_storm: Storm = $LightningStorm
@onready var animation_player: AnimationPlayer = $TypedLabel/AnimationPlayer
@onready var game_over_animation_player: AnimationPlayer = $GameOverAnimationPlayer
@onready var clouds: Clouds = $Clouds


func _ready() -> void:
	await tutorial.finished
	animation_player.play("fade_out")
	
	clouds.start()
	
	await section(["Oh look at that cloud.", "It's moving pretty fast.", "Is it trying to escape the sky?", "Good Luck.", "(That was sarcastic)"])
	await storm()
	await section(["Not terrible moves.", "But not great."])
	await storm()
	await section(["I mean, I've seen better clouds.", "Like that one in 1802.", ])
	await storm()
	await section(["It is a cloud...", "Right?"])
	await storm()
	await section(["Wait a second..."])
	await storm()
	await section(["That's not a cloud!", "Someone stop it!"])
	await storm()
	await section(["This lightning is useless.", "Like it has one job.", "Striking stuff."])
	await storm()
	await section(["What if I say please?", "Will you stop then?", "Well I guess we will never know."])
	await storm()
	await section(["It's getting awfully close to the exit...", "I mean, that's not the exit.", "Crap."])
	await storm()
	await section(["Sure you don't want to stay here?", "Last chance...", "It would look a lot better on me if you didn't escape."])
	await storm()
	await section(["Okay... FINE.", "But don't say I didn't try to stop you.", "Have a good life, or whatever..."])
	
	game_over_animation_player.play("game_win")
	#lightning_storm.start()


func _input(event: InputEvent) -> void:
	if not event.is_action_pressed("fullscreen"):
		return
	
	var is_fullscreen := DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN
	if is_fullscreen:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)


func section(texts: Array[String]) -> void:
	time_before_typing.start()
	await time_before_typing.timeout
	
	for t in texts:
		await type_text(t)
	
	time_after_typing.start()
	await time_after_typing.timeout
	animation_player.play("fade_out")


func storm() -> void:
	time_before_storm.start()
	await time_before_storm.timeout
	
	lightning_storm.start()
	storm_duration.start()
	await storm_duration.timeout
	lightning_storm.stop()


func type_text(text: String) -> void:
	animation_player.play("fade_in")
	typed_label.text = text
	typed_label.start_typing()
	await typed_label.finished
	time_between_types.start()
	await time_between_types.timeout


func _on_lightning_storm_struck() -> void:
	get_tree().paused = true
	game_over_animation_player.play("game_over")


func _on_game_over_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "game_win":
		get_tree().change_scene_to_file("res://content/scenes/game_win/game_win.tscn")
	else:
		get_tree().paused = false
		get_tree().change_scene_to_file("res://content/scenes/game_over/game_over.tscn")
