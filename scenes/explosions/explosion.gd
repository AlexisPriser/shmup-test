extends Area2D

var spin=false;
var spin_speed=random._random_rad()*randf_range(-1,1)*0.01
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if spin:
		rotation=random._random_rad()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if spin:
		rotation+=spin_speed
	pass

func switch_anim(name: String)->void:
	$AnimatedSprite2D.play(name)
	pass

func _on_sprite_animation_finished() -> void:
	queue_free()
	pass # Replace with function body.
