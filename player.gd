extends CharacterBody2D
class_name Player

var speed = 200
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	var direction = Vector2(0,0)
	
	if Input.is_action_pressed("move_left"):
		direction.x = -1
	if Input.is_action_pressed("move_right"):
		direction.x = 1
	velocity.x =  direction.x * speed
	move_and_slide()

func He
	


	
		
