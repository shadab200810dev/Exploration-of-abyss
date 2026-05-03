extends CharacterBody2D
class_name MC
var speed = 300

func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var direction = Vector2(0,0)
	if Input.is_action_pressed("move_left"):
		direction.x = -1
		$AnimatedSprite2D.play("walking left")
	if Input.is_action_pressed("move_right"):
		direction.x = 1
		$AnimatedSprite2D.play("walking right")
	if Input.is_action_just_pressed("space_bar"):
		$AnimatedSprite2D.play()
	if Input.is_action_just_released("move_right"):
		$AnimatedSprite2D.play("idle")
	if Input.is_action_just_released("move_left"):
		$AnimatedSprite2D.play("idle")
	if Input.is_action_just_pressed("space_bar"):
		$AnimatedSprite2D.play("attack")
	if Input.is_action_just_released("space_bar"):
		$AnimatedSprite2D.play("idle")
	
	velocity.x =  direction.x * speed
	move_and_slide()
	
func game_over():
	global_position = Vector2(911,-1768)

func _on_button_pressed() -> void:
	global_position = Vector2(60,337)



	
