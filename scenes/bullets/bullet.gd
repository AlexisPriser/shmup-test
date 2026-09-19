extends Area2D

class_name bullet

var speed=300
var dir=Vector2()
var explosion=preload("res://scenes/explosions/moy_explosion.tscn")
var shielded=preload("res://scenes/explosions/shielded.tscn")
var summoner=null
var damage=1
var side=""
var oside=""
var allow_outofbound=false
var outofbound=false;
var pierce=0

var _delta=0

func _physics_process(delta: float) -> void:
	_delta=delta
	if side=="player":
		modulate.a=0.5
	rotation=dir.angle()
	translate(dir*speed*delta)
	var height=util.get_animated_sprite_2d_size($AnimatedSprite2D)[1]
	scale.x=max(2*speed*delta/height,1)
	if outofbound && !allow_outofbound :
		death()
	
func _impact(area: Area2D)->void:
	var e_spin=true
	var explo=null
	var e_rv=10
	
	
	if area.is_in_group("enemy_shield"):
		explo=shielded.instantiate()
		explo.rotation=rotation
		e_spin=false
		e_rv=0
		var _ar=area.get_parent()
		_ar.hit(0,dir,_delta)
	else:
		area.hit(damage,dir,_delta)
		explo=explosion.instantiate()
	get_parent().add_child(explo)
	explo.position=position+random._random_vector(e_rv)
	explo.spin=e_spin
	
	if pierce==0:
		death()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	outofbound=true;
	pass # Replace with function body.

func _on_area_entered(area: Area2D) -> void:
	_impact(area)
	pass # Replace with function body.

func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	outofbound=false;
	pass # Replace with function body.

func death():
	queue_free()
