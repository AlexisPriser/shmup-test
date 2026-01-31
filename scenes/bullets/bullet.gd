extends Area2D

var speed=300
var dir=Vector2()
var explosion=preload("res://scenes/explosions/moy_explosion.tscn")
var summoner=null


func _physics_process(delta: float) -> void:
	rotation=dir.angle()
	translate(dir*speed*delta)
	var height=util.get_animated_sprite_2d_size($AnimatedSprite2D)[1]
	scale.x=max(2*speed*delta/height,1)
	
func _impact(area: Area2D)->void:
	var explo=explosion.instantiate()
	get_parent().add_child(explo)
	explo.position=position+random._random_vector(10)
	explo.spin=true
	area.hit(1)
	queue_free()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
	pass # Replace with function body.

func _on_area_entered(area: Area2D) -> void:
	_impact(area)
	pass # Replace with function body.
