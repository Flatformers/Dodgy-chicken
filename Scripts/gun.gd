extends Node2D

#variables
@onready var reload_timer : Timer = $ReloadTimer
@onready var shotSFX  = $AudioStreamPlayer2D
const BULLET = preload("res://Scenes/bullet.tscn")

var max_mag : int = 6
var magazine =max_mag





# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	look_at(get_global_mouse_position())
	animations()
	rotation_fixing()
	bullet_spawn()


func _on_reload_timer_timeout() -> void:
	print("reload finished")
	magazine = max_mag

func rotation_fixing():
	rotation_degrees = wrap(rotation_degrees, 0,360)
	if rotation_degrees > 90 and rotation_degrees < 270:
		scale.y = -1
	else:
		scale.y = 1
		
func bullet_spawn():
	if Input.is_action_just_pressed("fire"):
		print(magazine)
		if magazine >0:
			shootAudio()
			print("bullet shot")
			magazine -=1
			var bullet_scene = BULLET.instantiate()
			get_tree().root.add_child(bullet_scene)
			bullet_scene.global_position = $Marker2D.global_position
			bullet_scene.rotation = rotation + randf_range(-0.2,0.2)
		else:
			print("no bullet shot")
			if not reload_timer.is_stopped():
				return
				print("reload happening")
			reload_timer.start()
			print("start reload")

func animations():
	if reload_timer.is_stopped():
		$AnimatedSprite2D.play("default")
	else:
		$AnimatedSprite2D.play("reload")
		
func shootAudio():
	shotSFX.play()
