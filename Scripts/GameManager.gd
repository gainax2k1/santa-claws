extends Node2D

#music settings
var bg_music_playing : bool = true ## Set in menu
var bg_music_track : String = "res://Audio/jingle_bells_beat.ogg" ## string "res:// ...ogg"

#scene transition
var scene_current: String = "res://Scenes/game.tscn" ## string "res://Scenes/...tcsn"
var scene_previous : String = "res://Scenes/game.tscn" ## string "res://Scenes/...tcsn"

# Game State
@export var swiping : bool = false ## true when player is using action button
@export var game_locked : bool = false ## lock to stop progress between rounds

# Player info
@export var player_spawn_position : Vector2 = Vector2(146,505)
@export var player_points : int = 0 ## ammount of money player has earned, starting with zero

# Upgradeables
@export var swipe_DMG : int = 5 ## ammount of damage done by swipe, upgradeable
@export var swipe_DMG_price : int = 50 ## Price to upgrade swipe dmg
@export var player_speed = 300.0 ## How fast player moves
@export var player_speed_price : int = 200 ## price to upgrade player speed
@export var player_jump = -500  ## how high player can jump
@export var player_jump_price : int = 200 ## price to upgrade jump
@export var timer_max : float = 30.0 ## amount of time on the clock for the round, to be determined by player lvl...?
@export var timer_max_price : int = 200 ## price to upgrade timer

func bg_music_play(track_name : String = "res://Audio/jingle_bells_beat.ogg") -> void: ## recieves "res://Audio/Music/...ogg"
	if track_name != "":
		bg_music_track = track_name
	if bg_music_playing:
		$AudioStreamPlayer.stream = load(bg_music_track)
		$AudioStreamPlayer.play()

func toggle_bg_music(): ## toggles , loading current "bg_music_track" if playing.
	if bg_music_playing:
		$AudioStreamPlayer.stop()
	else:
		$AudioStreamPlayer.stream = load(bg_music_track)
		$AudioStreamPlayer.play()
		
	bg_music_playing = !bg_music_playing
	
func change_scene(target_scene : String, trans_effect : String = "Fade") -> void: ##handles scene trans, default to "Fade"
	## target_scene = "res://Scenes/...tscn", trans_effect "Fade", etc
	
	scene_previous = scene_current
	scene_current = target_scene
	
	print("Target scene: ", target_scene)
	print("Trans effect: ", trans_effect) #eventually, cool transition?
	print("Take care of preserving player coordinates in player_pos_previous? Not yet!")

	match trans_effect:
		"Fade":
			print("Fade transition")
			%SceneTransitionRect.transition_to(target_scene)
		_:
			print("Wildcard transition, default Fade")
