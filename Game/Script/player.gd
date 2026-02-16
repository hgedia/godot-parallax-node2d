extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = %AnimatedSprite2D

const SPEED = 170
const JUMP_VELOCITY = -450
const GRAVITY = 1800

func _physics_process(delta: float) -> void:
	if is_on_floor()==false:
		velocity.y += GRAVITY * delta
		
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY 
		
	var direction = Input.get_axis("Left" , "Right")
	if direction!=0:
		velocity.x = direction* SPEED 
	else:
		velocity.x = 0
		
	if Input.is_action_just_pressed("Down") and is_on_floor():
		position.y +=3
		
	move_and_slide()			

func _process(delta: float) -> void:
	update_animation()

func update_animation():
	if velocity.x !=0:
		sprite.flip_h = velocity.x <0
	
	if is_on_floor():
		if abs(velocity.x)>= 0.1:
			sprite.play("run")
		else:
			sprite.play("idle")
	else:
		sprite.play("jump")		
			
