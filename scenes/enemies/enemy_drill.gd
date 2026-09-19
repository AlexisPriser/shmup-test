extends EnemyParent
var a_gate=false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	lock_on_target=false;
	wakeup_time=1
	lockon_coef=0.5
	speed=20
	attack_delay=0.2
	#bullet=preload("res://scenes/bullets/enemy_bullet.tscn")
	super()
	pass # Replace with function body.

func _attack()->void:
	super()
	lock_on_target=true;
	#util.fan_shot(bullet,2,15,position,5,dir*-1,3,self,side)
	if a_gate:
		util.shotgun_shot(bullet,10,15,position,5,dir*-1,3,5,self,side)
	a_gate=true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	super(delta)
	if lock_on_target:
		position=util.move(position,dir,speed,delta)
	pass
