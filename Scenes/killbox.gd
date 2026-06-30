extends Area2D


func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass


func _on_body_entered(body) -> void:
	print("entered")
	body.queue_free()
	print("killed")
