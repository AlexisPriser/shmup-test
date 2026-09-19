extends Node

class_name util
static func delta_safe(val,delta=1/60)->float:
	return val*60*delta
	
static func move(position,velocity,speed,delta)->Vector2:
	var sp=delta_safe(speed,delta)
	return position.move_toward(position+velocity*sp,velocity.length()*sp)

static func get_animated_sprite_2d_size(animated_sprite_2d:AnimatedSprite2D) -> Vector2:
	return animated_sprite_2d.sprite_frames.get_frame_texture(animated_sprite_2d.animation, animated_sprite_2d.frame).get_size()

static func get_closest_target(target_group:String,_self:Node2D):
	var close_enemies=_self.get_tree().get_nodes_in_group(target_group)
	if close_enemies.size() > 0:
		var closest = null
		var closest_distance : float = INF

		for i in close_enemies:
			var distance : float = _self.position.distance_squared_to(i.position)
			if distance < closest_distance:
				closest = i
				closest_distance = distance
		return closest
	pass
static func dir_target(position:Vector2,target:Node2D):
	return (target.position-position).normalized()

static func spawn(scene:PackedScene,position:Vector2,_self:Node2D):
	var inst=scene.instantiate()
	_self.add_child(inst)
	inst.position=position
	return inst

static func set_side(val: String, _self:Area2D):
	_self.side=val
	if val=="player":
		_self.oside="enemy"
	else:
		_self.oside="player"
	_self.set_collision_layer_value(2, val=="player")
	_self.set_collision_mask_value(3, val=="player")
	_self.set_collision_mask_value(5, val=="player")
		
	_self.set_collision_layer_value(1, val=="enemy")
	_self.set_collision_mask_value(4, val=="enemy")
	pass
	
static func shoot_bullet(bullet:Resource, position:Vector2 ,shoot_offset:float, dir:Vector2, speed:float, _self: Node2D, side: String=""):
	var b=bullet.instantiate()
	_self.get_parent().add_child(b)
	b.position=position+dir*shoot_offset
	b.dir=dir
	b.rotation=dir.angle()
	b.speed=speed*60
	b.summoner=_self
	set_side(side,b)
	return b

static func fan_shot(bullet:Resource, n:float,angle_range:float, position:Vector2 ,shoot_offset:float, dir:Vector2, speed:float, _self: Node2D, side: String=""):
	var b_array=Array()
	for i in range(n):
		var a_r=-angle_range+((angle_range*2)/(n-1))*i
		var dir2=Vector2().from_angle(dir.angle()+deg_to_rad(a_r))
		var b=shoot_bullet(bullet,position,shoot_offset,dir2,speed,_self,side)
		b_array.append(b)
	return b_array
	
static func shotgun_shot(bullet:Resource, n:float,angle_range:float, position:Vector2 ,shoot_offset:float, dir:Vector2, speed:float,speedM:float, _self: Node2D, side: String=""):
	var b_array=Array()
	for i in range(n):
		var a_r=random._rand_range(-angle_range,angle_range)
		var dir2=Vector2().from_angle(dir.angle()+deg_to_rad(a_r))
		var b=shoot_bullet(bullet,position,shoot_offset,dir2,random._rand_range(speed,speedM),_self,side)
		b_array.append(b)
	return b_array

static func shockwave_shot(bullet:Resource, n:float, sin_ratio:float, position:Vector2 ,shoot_offset:float, dir:Vector2, speed:float, _self: Node2D, side: String=""):
	var b_array=Array()
	for i in range(n):
		var a=i*(360/n)
		var dir2=(Vector2().from_angle(deg_to_rad(a))*Vector2(sin_ratio,1)).rotated(dir.angle())
		var b=shoot_bullet(bullet,position,shoot_offset,dir2,speed,_self,side)
		b_array.append(b)
	return b_array
