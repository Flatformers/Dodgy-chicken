extends CharacterBody2D

#variables
@export var speed =300
@onready var sprint_timer : Timer = $SprintTimer
@onready var wait_timer: Timer = $WaitTimer
@onready var AnimatedSprite2d = $AnimatedSprite2D

var sprinted = false;

#All timers one_shot = true

func _ready() -> void:
	pass
func sprint_check():
	
	#Sprinting
	if Input.is_action_pressed("sprint") && sprinted == false:
		speed = 9000;
		sprint_timer.paused = false 
	else:
		sprint_timer.paused = true
		speed = 6000
	
	

#Actual Movement
func _physics_process(delta: float) -> void:
	#Input directions
	var input_direction= Input.get_vector("left","right","up","down")
	velocity = input_direction *speed*delta
	
	sprint_check()
	check_animation()
	move_and_slide()


func _on_timer_timeout() -> void:
	sprinted = true
	wait_timer.start()


func _on_wait_timer_timeout() -> void:
	sprinted = false
	sprint_timer.start()

func check_animation():
	if Input.is_action_pressed("left"):
		$AnimatedSprite2D.flip_h = true
	elif Input.is_action_pressed("right"):
		$AnimatedSprite2D.flip_h = false
	
	if Input.is_action_pressed("sprint") && sprinted == false:
		AnimatedSprite2d.play("run")
		
	elif Input.is_anything_pressed():
		AnimatedSprite2d.play("idle")
	else:
		AnimatedSprite2d.pause()
	
