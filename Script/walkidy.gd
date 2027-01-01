extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

signal Player_Died

const SPEED = 75

var direction := -1 # -1 = left, 1 = right

func _physics_process(delta: float) -> void:
	#Add animation.
	if is_on_floor():
		if velocity.x > 1 or velocity.x < -1 :
			animated_sprite_2d.animation = "Walk"
		else:
			animated_sprite_2d.animation = "Idle"

	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		if velocity.y > 0:
			animated_sprite_2d.animation = "Drop"

	# Walkidy Move AI.

	velocity.x = direction * SPEED
	move_and_slide()

	if is_on_wall():
		direction *= -1
		animated_sprite_2d.flip_h = direction > 0

	move_and_slide()
	
	if direction == 1:
		animated_sprite_2d.flip_h = false
	elif direction == -1:
		animated_sprite_2d.flip_h = true


#func _on_area_2d_body_entered(body: Node2D) -> void:
	#if (body.name) == "Player":
	#	emit_signal("player_died",body)
	#print(body.name)
	
