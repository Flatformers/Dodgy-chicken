extends CharacterBody2D


@onready var chicken = $"../Chicken"
@onready var dieSFX = $AudioStreamPlayer2D
var speed = 3000
var health = randi_range(2,4)


#var xp :int = 0

func _ready():
	add_to_group("zombies")

func _physics_process(delta: float) -> void:
	var direction = (chicken.position - position).normalized()
	velocity = direction *speed*delta
	checkAnimation(direction)
	move_and_slide()

func checkAnimation(direction):
	if direction.x <0:
		$AnimatedSprite2D.flip_h = true;
	elif direction.x >=0:
		$AnimatedSprite2D.flip_h = false;
		
	$AnimatedSprite2D.play("walk")
	
func takeDamage():
	dieSFX.play()
	health-=1
	if health <1:
		Global.currentScore += 10
		print(Global.currentScore)
		queue_free()
	speed = -2000 
	await get_tree().create_timer(0.1).timeout
	speed = 2000


	
