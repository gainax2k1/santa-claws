extends CharacterBody2D
class_name Player

const SPEED = 300.0

@export var gravity = 3000 ## probably constant?
@export var jump_speed = -1000 ## change with upgrades
@export var swipe_force = 1000 ## force applied to object when swiping, change with upgrades

func _ready() -> void:
	#position = GameManager.player_spawn_position
	pass
	
func _process(delta: float) -> void: ## prolly save to remove
	if Input.is_action_pressed("ui_accept"):
		%Claw.visible = true
		%Claw.play("swipe")
		GameManager.swiping = true
	else:
		%Claw.visible = false
		GameManager.swiping = false
		
			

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
	velocity.x = direction * SPEED

	if velocity == Vector2(0,0):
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
		velocity.y = jump_speed
		
	velocity.y += gravity * delta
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
				body.apply_central_impulse(impulse)

	elif not Input.is_action_pressed("ui_accept"):
		%Claw.visible = false
		GameManager.swiping = false

func _on_claw_area_2d_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	print("area_rid:", area_rid)
	print("area: ", area)
	print("area_shape_index: ", area_shape_index)
	print("local_shape_index: ", local_shape_index)


func _on_claw_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	print("body_rid: ", body_rid)
	print("body: ", body)
	print("body_shape_index: ", body_shape_index)
	print("local_shape_index: ", local_shape_index)
	
