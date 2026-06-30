extends CPUParticles2D

@onready var chicken: CharacterBody2D = $"../Chicken"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	emitting=false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x = chicken.position.x
	position.y = chicken.position.y
	
	
