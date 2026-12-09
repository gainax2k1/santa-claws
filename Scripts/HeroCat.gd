extends CharacterBody2D
class_name Player

const SPEED = 300.0

@export var gravity = 3000
@export var jump_speed = -3000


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
	
	
func stop_hero() -> void:
	%HeroCat.stop()
	%HeroCat.frame = 0
	
func move_hero(delta): ## recieves inputs and moves hero-cat
	# only allow jumping when on the ground
	var jump = Input.is_action_just_pressed("ui_up")
	
	var move_vector: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	velocity = move_vector * SPEED
	
	'''
	if velocity.x > 0:
		$HeroCatBig.play("Facing-Right")
	elif velocity.x < 0:
		$HeroCatBig.play("Facing-Left")
	elif velocity.y > 0:
		$HeroCatBig.play("Facing-Down")
	elif velocity.y < 0:
		$HeroCatBig.play("Facing-Up")
	'''
	if velocity == Vector2(0,0):
		stop_hero()
	else:
		if velocity.x < 0:
			%HeroCat.flip_h = true
			%Claw.flip_h = true
			%Claw.position = Vector2(-27,13)
		else:
			%HeroCat.flip_h = false
			%Claw.flip_h = false
			%Claw.position = Vector2(27,13)
		%HeroCat.play("walking")
	if jump and is_on_floor():
		velocity.y = jump_speed
	#else:
	velocity.y += gravity * delta
	move_and_slide()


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
