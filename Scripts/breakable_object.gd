extends RigidBody2D

@export var ObjHP : int = 0 ## Number of hitpoints for object
@export var ObjValue : int = 0 ##  Number of points for destructionnn
@export var break_effect : PackedScene ## Scene to play when objecet destroyed
@export var sprite: CanvasItem ## sprite for the object

func _ready():
	# Automatically finds the first Sprite2D or AnimatedSprite2D child
	for child in get_children():
		if child is Sprite2D or child is AnimatedSprite2D:
			sprite = child
			break

func on_swiped(impulse: Vector2) -> void:
	if freeze:
		freeze = false
		await get_tree().physics_frame
	take_damage(impulse)
	apply_impulse(impulse)

func take_damage(impulse : Vector2) -> void:
	ObjHP -= GameManager.swipe_DMG
	if ObjHP <= 0:
		GameManager.player_points += ObjValue
		destroy_obj()
	else:
		flash_damage()
		

func flash_damage() -> void:
	if not sprite:
		return
		
	var tween = create_tween()
	sprite.modulate = Color.GREEN
	tween.tween_property(sprite, "modulate", Color.WHITE, 0.15)

func destroy_obj() -> void:
	# Loop through all children attached to this big object
	for child in get_children():
		if child is RigidBody2D:
			# reparent 
			child.reparent(get_parent(), true)
			# Unfreeze  children
			child.set_deferred("freeze", false)
			# scatter impulse
			var scatter = Vector2(randf_range(-150, 150), randf_range(-200, -50))
			child.apply_impulse(scatter)
			
			
	if break_effect:
		var effect = break_effect.instantiate()
		effect.global_position = global_position
		get_parent().add_child(effect)
		
	# Delete the breakable object
	queue_free()
