extends EnemyParent

class_name enemy_basic

func _attack()->void:
	super()
	util.fan_shot(bullet,3,30,position,shoot_offset,dir,1.25,self,side)
	attacking=false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	wakeup_time=0
	attack_delay=1
	super()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	super(delta)
	pass
