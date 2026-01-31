extends Area2D

var bullet=preload("res://scenes/bullets/drone_bullet.tscn")

var dir=Vector2()
var side="player"
var offset_rad1=deg_to_rad(120)
var offset_rad2=deg_to_rad(-120)
var offset_distB=20
var number=0
var summoner=null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	dir=Vector2().from_angle(rotation)
	var offset_rad=offset_rad1
	if(number % 2==0):
		offset_rad=offset_rad2
	var offset_dist=offset_distB+(offset_distB*floor(number/2))
	if(is_instance_valid(summoner)):
		rotation=summoner.rotation
		var targ_pos=summoner.position+Vector2().from_angle(offset_rad+rotation)*offset_dist
		position=lerp(position,targ_pos,0.05)
	if Input.is_action_pressed("attack"):
		var b=util.shoot_bullet(bullet,position,5,dir,600,self,side)
		b.scale.x-=2*(number%2)
	pass
