extends CharacterBody2D
class_name Player

@export var GRAVITY = 3000 ## probably constant?
@export var swipe_force = 1000 ## force applied to object when swiping, seperate from HP_damage.

func _ready() -> void:
	position = GameManager.player_spawn_position

func _physics_process(delta: float) -> void:
	move_hero(delta)
	swipe_action()

func stop_hero() -> void:
	%HeroCat.stop()
	%HeroCat.frame = 0
	
func move_hero(delta): ## recieves inputs and moves hero-cat
	# only allow jumping when on the ground
	var jump = Input.is_action_just_pressed("ui_up")
	
	# i don't want the full vector, just left and right
	# var move_vector: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	var direction := Input.get_axis("ui_left", "ui_right")

	#velocity = move_vector * SPEED
	velocity.x = direction * GameManager.player_speed

	if velocity.x == 0:
		stop_hero()
	else:
		if velocity.x < 0:
			%HeroCat.flip_h = true
			%Claw.flip_h = true
			%Claw.position = Vector2(-27,13)
			%ClawBody.position = Vector2(-32, 0)
		else:
			%HeroCat.flip_h = false
			%Claw.flip_h = false
			%Claw.position = Vector2(27,13)
			%ClawBody.position = Vector2(32.5, 0)
		%HeroCat.play("walking")
	if jump and is_on_floor():
		velocity.y = GameManager.player_jump
		
	velocity.y += GRAVITY * delta
	move_and_slide()


func swipe_action() -> void:
	if Input.is_action_just_pressed("ui_accept"): # if GameManager.swiping:
		%Claw.visible = true
		%Claw.play("swipe")
		GameManager.swiping = true
		
		# Check all bodies ALREADY overlapping the claw's Area2D right now
		for body in %ClawBody.get_overlapping_bodies():
			if body is RigidBody2D:
				# adjust impulse depending on direction herocat is facing
				var facing_dir = -1.0 if %HeroCat.flip_h else 1.0
				var impulse = Vector2(facing_dir, -0.3).normalized() * swipe_force ## -0.3 adjust the impact upwards
				# Unfreeze and apply impulse 		
				if body.has_method("on_swiped"):
					body.on_swiped(impulse)
				else:
					body.freeze = false
					body.apply_impulse(impulse)

	elif not Input.is_action_pressed("ui_accept"):
		%Claw.visible = false
		GameManager.swiping = false
