extends Node2D

var summoner=null
var side="player"
var radius=50
var radius_max=200
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _draw() -> void:
	draw_circle(Vector2(0,0),radius,"WHITE",false)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$AnimatedSprite2D.set_speed_scale(1+radius/radius_max)
	radius+=delta*20
	var rad_coef=radius/radius_max
	var death=true
	if Input.is_action_pressed("special") && is_instance_valid(summoner) && radius<radius_max:
		death=false
		
	queue_redraw()
	
	var bullets=get_tree().get_nodes_in_group("bullet")
	for bullet in bullets:
		if is_instance_valid(bullet):
			if bullet.position.distance_to(position)<=radius:
				util.set_side(side,bullet)
				bullet.speed+= min(sqrt(0.05*bullet.speed/(bullet.position.distance_to(position)+1)),1000)
				bullet.dir=lerp(bullet.dir.normalized(),util.dir_target(bullet.position,self),0.1*(1+rad_coef))
	
	if !death:
		position=summoner.position
	else:
		queue_free()
	pass
