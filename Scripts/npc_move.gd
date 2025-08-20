extends Sprite2D

func _process(delta: float) -> void:
	self.global_position.x += randf_range(-1000,1000) * delta
