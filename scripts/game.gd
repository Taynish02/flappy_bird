extends Node2D

@onready var obstacle_spawner: Node2D = $ObstacleSpawner
@onready var ground: StaticBody2D = $Ground
@onready var hud: CanvasLayer = $HUD
@onready var player: RigidBody2D = $Player

var score := 0
var high_score := 0
var equipped_skin := "default"

var save_file_path := "user://save_game.data"

func _ready() -> void:
	load_high_score()
	apply_skin()
	hud.game = self
	hud.set_score(score)

func apply_skin() -> void:
	if equipped_skin == "gold":
		player.modulate = Color(1.0, 0.85, 0.2)
	elif equipped_skin == "cyan":
		player.modulate = Color(0.4, 1.0, 1.0)
	elif equipped_skin == "shadow":
		player.modulate = Color(0.3, 0.3, 0.35)
	else:
		player.modulate = Color(1.0, 1.0, 1.0)

func _on_player_game_started() -> void:
	obstacle_spawner.start()
	hud.hide_start_message()

func _on_player_died() -> void:
	obstacle_spawner.stop()
	ground.animation_player.pause()
	get_tree().call_group("obstacles", "stop")
	
	if score > high_score:
		high_score = score
	save_high_score()
	
	await get_tree().create_timer(0.5).timeout
	hud.show_game_over_screen(score, high_score)

func _on_player_scored() -> void:
	score += 1
	hud.set_score(score)

func save_high_score() -> void:
	var save_data = FileAccess.open(save_file_path, FileAccess.WRITE)
	save_data.store_var(high_score)
	save_data.store_var(equipped_skin)
	save_data.close()

func load_high_score() -> void:
	if FileAccess.file_exists(save_file_path):
		var save_data = FileAccess.open(save_file_path, FileAccess.READ)
		high_score = save_data.get_var()
		if save_data.get_position() < save_data.get_length():
			var saved_skin = save_data.get_var()
			if typeof(saved_skin) == TYPE_STRING:
				equipped_skin = saved_skin
		save_data.close()
