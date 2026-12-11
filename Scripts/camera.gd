extends Camera2D



func _process(delta: float) -> void:
	%TimerLabel.text = "Timer: " +  str(floori(%Timer.time_left))
	%PtsLabel.text = "Points earned: " + str(GameManager.player_points)
	pass

func _ready() -> void:
	set_timer()
	start_timer()

func set_timer() -> void: ## set's timer to max timer
	%Timer.wait_time = GameManager.timer_max

func start_timer() -> void: ## starts round timer
	%TimerLabel.visible = true
	set_timer()
	%Timer.start()

func _on_check_button_toggled(toggled_on: bool) -> void:
	GameManager.toggle_bg_music()

func _on_timer_timeout(): ## need to add the daily reset shtuff here
	play_whistle()
	GameManager.game_locked = true
	%Timer.stop()
	get_tree().paused = true # Freezes the entire game world
	print("Time's up for the day!")
	%DialogBox.visible = true
	refresh_shop()
	%ShopWindow.visible = true
	GameManager.bg_music_play("res://Audio/shopping.ogg")
	%ShopAudio.play()
	
func play_purchase() -> void: ## plays checkout sound
	%ShopAudio.stream = load("res://Audio/purchase.ogg")
	%ShopAudio.play()
	
func play_whistle() -> void: ## plays whistle sound
	%WhistlePlayer.stream = load("res://Audio/whistle.ogg")
	%WhistlePlayer.play()
	
	
## Here there be monsers


func refresh_shop() -> void: ## adjusts prices/labels for shop
	%UpgradePower.text = "Stronger Swipe - " + str(GameManager.swipe_DMG_price) + " pts."
	if GameManager.swipe_DMG_price > GameManager.player_points:
		%UpgradePower.disabled = true
	else:
		%UpgradePower.disabled = false
	
	%UpgradeTime.text = "More Time - " + str(GameManager.timer_max_price) + " pts."
	if GameManager.timer_max_price > GameManager.player_points:
		%UpgradeTime.disabled = true
	else:
		%UpgradeTime.disabled = false
		
	%UpgradeJump.text = "Jump Higher - " + str(GameManager.player_jump_price) + " pts."
	if GameManager.player_jump_price > GameManager.player_points:
		%UpgradeJump.disabled = true
	else:
		%UpgradeJump.disabled = false
		
	%UpgradeSpeed.text = "Move Faster - " + str(GameManager.player_speed_price) + " pts."
	if GameManager.player_speed_price > GameManager.player_points:
		%UpgradeSpeed.disabled = true
	else:
		%UpgradeSpeed.disabled = false

func _on_next_round_pressed() -> void: ## Start next round
	GameManager.game_locked = false
	play_whistle()
	get_tree().paused = false # Thaws the entire game world
	GameManager.bg_music_play("res://Audio/shoveling_beat.ogg")
	get_tree().reload_current_scene()

func _on_upgrade_speed_pressed() -> void:
	if GameManager.player_points >= GameManager.player_speed_price:
		GameManager.player_speed *= 2
		GameManager.player_points -= GameManager.player_speed_price
		GameManager.player_speed_price *=2
		play_purchase()
		refresh_shop()

func _on_upgrade_jump_pressed() -> void:
	if GameManager.player_points >= GameManager.player_jump_price:
		GameManager.player_jump *= 2
		GameManager.player_points -= GameManager.player_jump_price
		GameManager.player_jump_price *=2
		play_purchase()
		refresh_shop()

func _on_upgrade_time_pressed() -> void:
	if GameManager.player_points >= GameManager.timer_max_price:
		GameManager.timer_max *= 2
		GameManager.player_points -= GameManager.timer_max_price
		GameManager.timer_max_price *=2
		play_purchase()
		refresh_shop()

func _on_upgrade_power_pressed() -> void:
	if GameManager.player_points >= GameManager.swipe_DMG_price:
		GameManager.swipe_DMG *= 2
		GameManager.player_points -= GameManager.swipe_DMG_price
		GameManager.swipe_DMG_price *=2
		play_purchase()
		refresh_shop()
