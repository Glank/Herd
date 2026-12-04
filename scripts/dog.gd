extends CharacterBody2D

@onready var tail : AnimatedSprite2D = $tail

const ANG_SPEED = PI*3
const SPEED = 300.0

func _physics_process(delta: float) -> void:
	# Handle jump.
	if Input.is_action_pressed("go"):
		var speed = 1.0
		if Input.is_action_pressed("sprint"):
			speed *= 2.0
		if Input.is_action_pressed("crawl"):
			speed /= 2.0
		velocity.x = cos(rotation)*speed*SPEED
		velocity.y = sin(rotation)*speed*SPEED
		tail.speed_scale = speed
	elif Input.is_action_pressed("back"):
		velocity.x = cos(rotation+PI)*0.5*SPEED
		velocity.y = sin(rotation+PI)*0.5*SPEED
		tail.speed_scale = 0.5
	else:
		velocity *= 0
		tail.speed_scale = 0.1

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		rotation += direction * ANG_SPEED * delta

	move_and_slide()
