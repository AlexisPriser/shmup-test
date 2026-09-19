extends Area2D

@export var speed = 4 # How fast the player will move (pixels/sec).
var screen_size # Size of the game window.
var angle=0

var drone = preload("res://scenes/player/player_drone.tscn")
var bullet=preload("res://scenes/bullets/player_bullet.tscn")
var homing_lazer=preload("res://scenes/bullets/homing_lazer.tscn")
var gravity_bomb=preload("res://scenes/player/gravity_bomb.tscn")
var gb=null
var shoot_offset=20

var side="player"

var hp=100

var _delta=0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	position=screen_size/2
	
	for i in range(0,4):
		var d_i=drone.instantiate()
		get_parent().add_child(d_i)
		d_i.number=i
		d_i.summoner=self
	
	
	pass # Replace with function body.
	
func hit(val,velocity,delta)-> void:
	hp-=val
	#dir+=velocity

func _input(event):
	# Getting the movement of the mouse so the sprite can follow its position.
	if event is InputEventMouseMotion:
		#rotation_degrees=get_angle_to(get_local_mouse_position())
		pass
	#if event is InputEventMouseButton:
		#if event.button_index == MOUSE_BUTTON_LEFT:
			#if event.pressed:
				#print("Left button was clicked at ", event.position)
				#position.move_toward(get_global_mouse_position(),100.0)
# Called every frame. 'delta' is the elapsed time since the previous frame.
var target = Vector2.ZERO

func _physics_process(delta):
	_delta=delta
	look_at(get_global_mouse_position())
	var velocity = Vector2.ZERO
	var mouse = get_global_mouse_position()
	var dir=(mouse-position).normalized()
	if Input.is_action_just_pressed("special"): # when click Left mouse button
		
		var b_array=util.shockwave_shot(homing_lazer,100,0.1,position,0,dir,10,self,side)
		#for b in b_array:
			#b.reparent(metaball_access)
		#if !is_instance_valid(gb):
			#gb=gravity_bomb.instantiate()
			#get_parent().add_child(gb)
			#gb.summoner=self
	#if global_position.distance_to(target) > 5:
		#position=mouse
		#position.move_toward(mouse,position.distance_to(target)/2.0)
	if Input.is_action_pressed("attack"):
		var o_m=6
		var a1=Vector2.from_angle(rotation+deg_to_rad(90))*o_m
		var a2=Vector2.from_angle(rotation+deg_to_rad(-90))*o_m
		util.shoot_bullet(bullet,position+a1,shoot_offset,dir,10,self,side)
		util.shoot_bullet(bullet,position+a2,shoot_offset,dir,10,self,side)
		#b1.scale.x=-1

	if Input.is_action_pressed("up"):
		velocity+=Vector2.UP
	if Input.is_action_pressed("down"):
		velocity+=Vector2.DOWN
	if Input.is_action_pressed("left"):
		velocity+=Vector2.LEFT
	if Input.is_action_pressed("right"):
		velocity+=Vector2.RIGHT
	
	position=util.move(position,velocity,speed,delta)
	
	#var velocity = Vector2.ZERO # The player's movement vector.
	pass
