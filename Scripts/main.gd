extends Node2D

@onready var chicken = $Chicken
@onready var zombie_scene = preload("res://Scenes/zombie.tscn")
@onready var upgrade_scene = preload("res://Scenes/upgrade.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_zombie_timer_timeout() -> void:
	var zombie = zombie_scene.instantiate()
	
	var posX 
	var posY
	#random position stuff
	var rando = randi_range (1,2)
	#random X
	if rando ==1:
		posX = -170
	else:
		posX = 170
	 #randomY
	rando = randi_range(1,2)
	if rando ==1:
		posY = -100
	else:
		posY = 100
	#actual positioning now
	
	zombie.position.x = chicken.position.x + posX
	zombie.position.y = chicken.position.y + posY
	
	add_child(zombie)
	
	
