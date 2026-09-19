extends Area2D

class_name EnemyParent

var explosion=preload("res://scenes/explosions/super_explosion.tscn")

var hp=10

var bullet = preload("res://scenes/bullets/enemy_bullet.tscn")
var shoot_offset=20

var side="enemy"

var target=null
var target_pos=Vector2(0,0)
var dir=target_pos

var attack_delay=0.1
var wakeup_time=0.2
var lock_on_target=true;
var attacking=false;
var lockon_coef=1
var speed=0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	target=get_tree().get_nodes_in_group("player")[0]
	$Timer_until_attack.start(wakeup_time)
	pass # Replace with function body.

func hit(val,velocity,delta)-> void:
	hp-=val
	position=util.move(position,velocity,velocity.length(),delta)
	
func death()->void:
	var explo=explosion.instantiate()
	get_parent().add_child(explo)
	explo.position=position
	
	queue_free()
	pass

func _attack()->void:
	attacking=true;
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if is_instance_valid(target) && lock_on_target:
		dir=lerp(dir,(target_pos-position).normalized(),delta*lockon_coef)
		rotation=(dir*10).angle()-deg_to_rad(90)
		target_pos=target.position
	if hp<=0:
		death()
	pass


func _on_area_entered(area: Area2D) -> void:
	pass # Replace with function body.


func _on_timer_timeout() -> void:
	$Timer_until_attack.stop()
	$Timer_attack.start(attack_delay)
	if is_instance_valid(target):
		_attack()
	pass # Replace with function body.


func _on_timer_attack_timeout() -> void:
	if is_instance_valid(target):
		_attack()
	pass # Replace with function body.
