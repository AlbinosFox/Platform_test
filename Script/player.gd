extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var jump_sound: AudioStreamPlayer2D = $JumpSound

var level: int = 1
var jumpcount: int = 0
var DoubleJump = true # Check Unlocked Double Jump in future.

const SPEED = 300.0
const JUMP_VELOCITY = -700.0

func _physics_process(delta: float) -> void:
	#Add animation.
	if is_on_floor():
		if DoubleJump == true:
			jumpcount = 2
		else:
			jumpcount = 1

		if velocity.x > 1 or velocity.x < -1 :
			animated_sprite_2d.animation = "Run"
		else:
			animated_sprite_2d.animation = "Idle"
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		if velocity.y > 0:
			animated_sprite_2d.animation = "Fall"

	# Handle jump.
	if Input.is_action_just_pressed("jump") and jumpcount >0:
		velocity.y = JUMP_VELOCITY
		animated_sprite_2d.animation = "Jump"
		jumpcount -= 1
		jump_sound.play()

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	if direction == 1:
		animated_sprite_2d.flip_h = false
	elif direction == -1:
		animated_sprite_2d.flip_h = true
	
	# Hit by enemies
#func _on_area_2d_body_entered(body:Node2D) -> void:
#	if body.is_in_group("Enemy"):
#		print(body.name)

func _on_area_2d_body_entered(body: Node2D) -> void:
	#if (body.name) == "Walkidy":
	print(body.name)

#Signal handler

#func _on_exit_body_entered(body: Node2D) -> void:
	#if body.name == "Player":
	#	level += 1
	#	print(level)
