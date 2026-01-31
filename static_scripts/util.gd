extends Node

class_name util

static func get_animated_sprite_2d_size(animated_sprite_2d:AnimatedSprite2D) -> Vector2:
	return animated_sprite_2d.sprite_frames.get_frame_texture(animated_sprite_2d.animation, animated_sprite_2d.frame).get_size()

static func dir_target(position:Vector2,target:Node2D):
	return (target.position-position).normalized()

static func spawn(scene:PackedScene,position:Vector2,_self:Node2D):
	var inst=scene.instantiate()
	_self.get_parent().add_child(inst)
	inst.position=position
	return inst

static func set_side(val: String, _self:Area2D):
	_self.set_collision_layer_value(2, val=="player")
	_self.set_collision_mask_value(3, val=="player")
		
	_self.set_collision_layer_value(1, val=="enemy")
	_self.set_collision_mask_value(4, val=="enemy")
	pass
	
static func shoot_bullet(bullet:Resource, position:Vector2 ,shoot_offset:float, dir:Vector2, speed:float, _self: Node2D, side: String=""):
	var b=bullet.instantiate()
	_self.get_parent().add_child(b)
	b.position=position+dir*shoot_offset
	b.dir=dir
	b.rotation=dir.angle()
	b.speed=speed
	b.summoner=_self
	set_side(side,b)
	return b

static func fan_shot(bullet:Resource, n:float,angle_range:float, position:Vector2 ,shoot_offset:float, dir:Vector2, speed:float, _self: Node2D, side: String=""):
	for i in range(n):
		var a_r=-angle_range+((angle_range*2)/(n-1))*i
		var dir2=Vector2().from_angle(deg_to_rad(rad_to_deg(dir.angle())+a_r))
		shoot_bullet(bullet,position,shoot_offset,dir2,speed,_self,side)
	pass
