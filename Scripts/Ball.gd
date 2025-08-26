extends RigidBody2D

const SPEEDUP = 4
const MAXSPEED = 300

func _ready():
	set_physics_process(true)

func _physics_process(delta):
	var bodies = get_colliding_bodies()
	
	for body in bodies:
		if body.is_in_group("Bricks"):
			body.queue_free()
		
		if body.get_name() == "Paddle":
			var speed = linear_velocity.length()
			var direction = position - body.get_node("Ancor").get_global_pos()
			var velocity = direction.normalized()*min(speed+SPEEDUP*delta, MAXSPEED*delta)
			set_linear_velocity(velocity)
