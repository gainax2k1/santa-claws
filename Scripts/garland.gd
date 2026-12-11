extends RigidBody2D
'''
var velocity = Vector2(250, 250)

func _physics_process(delta):
	var collision_info = move_and_collide(velocity * delta)
	if collision_info and GameManager.swiping:
		velocity = velocity.bounce(collision_info.get_normal())
'''

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_area_2d_body_entered(body: Node2D) -> void:
	print("body: ", body)
	if body.name == "HeroCat":
		print("entered by herocat")
		if GameManager.swiping:
		
			print("SWIPED!")
			set_deferred("freeze", false)
			#freeze = false
			print("freeze: ", freeze)
		else:
			print("not swiped")
