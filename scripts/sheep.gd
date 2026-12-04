extends CharacterBody2D
class_name Sheep

const MAX_SPEED = 200.0
const ANG_SPEED = PI*3

var dog : CharacterBody2D
var startled : float = 0.0

func _ready() -> void:
	for child in get_parent().get_children():
		if child.name == "Dog":
			dog = child
			break
	if not dog:
		push_error("Dog not found.")
		
func startle() -> void:
	startled = 0.1

func _physics_process(delta: float) -> void:
	var dog_diff = dog.position-position
	if dog_diff.length() < 200:
		#panic, run away from dog
		var facing = Vector3(cos(rotation), sin(rotation), 0)
		var dog_d3 = Vector3(dog_diff.x, dog_diff.y, 0).normalized()
		var angle = facing.angle_to(dog_d3)
		if abs(angle) < 3*PI/4:
			var cross = facing.cross(dog_d3)
			if cross.z < 0:
				rotation += ANG_SPEED*delta
			else:
				rotation -= ANG_SPEED*delta
		velocity.x = cos(rotation)*MAX_SPEED
		velocity.y = sin(rotation)*MAX_SPEED
	elif startled > 0:
		rotation += randf_range(-1,1)*ANG_SPEED*delta
		velocity.x = cos(rotation)*MAX_SPEED
		velocity.y = sin(rotation)*MAX_SPEED
		startled-=delta
	else:
		velocity *= 0
	move_and_slide()
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		if collider is Sheep:
			collider.startle()
		
