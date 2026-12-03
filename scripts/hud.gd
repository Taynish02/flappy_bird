extends CanvasLayer

@onready var score_label: Label = $ScoreLabel
@onready var start_message: TextureRect = $ScoreLabel/StartMessage
@onready var game_over_screen: Control = $GameOverScreen

@onready var shop_button: Button = $ShopButton
@onready var shop_panel: Panel = $ShopPanel
@onready var default_button: Button = $ShopPanel/DefaultButton
@onready var skin1_button: Button = $ShopPanel/Skin1Button
@onready var skin2_button: Button = $ShopPanel/Skin2Button
@onready var skin3_button: Button = $ShopPanel/Skin3Button

var game: Node2D

func _ready() -> void:
	start_message.visible = true
	game_over_screen.visible = false
	shop_panel.visible = false

func set_score(new_score: int) -> void:
	score_label.text = str(new_score)

func hide_start_message() -> void:
	shop_button.visible = false
	shop_panel.visible = false
	var tween: Tween = get_tree().create_tween()
	tween.tween_property(start_message, "modulate:a", 0.0, 0.5)

func show_game_over_screen(score: int, high_score: int) -> void:
	game_over_screen.init_screen(score, high_score)
	
	game_over_screen.modulate.a = 0.0
	game_over_screen.visible = true
	
	var tween: Tween = get_tree().create_tween()
	tween.tween_property(game_over_screen, "modulate:a", 1.0, 0.5)

func update_shop() -> void:
	default_button.text = "DEFAULT: EQUIPPED" if game.equipped_skin == "default" else "DEFAULT"
	
	if game.high_score < 25:
		skin1_button.text = "GOLD (BEST 25)"
		skin1_button.disabled = true
	else:
		skin1_button.disabled = false
		skin1_button.text = "GOLD: EQUIPPED" if game.equipped_skin == "gold" else "EQUIP GOLD"
	
	if game.high_score < 50:
		skin2_button.text = "CYAN (BEST 50)"
		skin2_button.disabled = true
	else:
		skin2_button.disabled = false
		skin2_button.text = "CYAN: EQUIPPED" if game.equipped_skin == "cyan" else "EQUIP CYAN"
	
	if game.high_score < 100:
		skin3_button.text = "SHADOW (BEST 100)"
		skin3_button.disabled = true
	else:
		skin3_button.disabled = false
		skin3_button.text = "SHADOW: EQUIPPED" if game.equipped_skin == "shadow" else "EQUIP SHADOW"

func _on_shop_button_pressed() -> void:
	shop_panel.visible = true
	update_shop()

func _on_close_button_pressed() -> void:
	shop_panel.visible = false

func _on_default_button_pressed() -> void:
	game.equipped_skin = "default"
	game.apply_skin()
	game.save_high_score()
	update_shop()

func _on_skin_1_button_pressed() -> void:
	game.equipped_skin = "gold"
	game.apply_skin()
	game.save_high_score()
	update_shop()

func _on_skin_2_button_pressed() -> void:
	game.equipped_skin = "cyan"
	game.apply_skin()
	game.save_high_score()
	update_shop()

func _on_skin_3_button_pressed() -> void:
	game.equipped_skin = "shadow"
	game.apply_skin()
	game.save_high_score()
	update_shop()
