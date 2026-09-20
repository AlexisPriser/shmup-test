extends bullet

var target=null
var impacted=false
var radius=0

func _ready() -> void:
	pierce=-1
	allow_outofbound=true
	target=util.get_closest_target("enemy",self)

func _impact(area: Area2D)->void:
	impacted=true
	allow_outofbound=false
	super(area)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	dir*=1+delta/2
	#speed+=10
	target=util.get_closest_target("enemy",self)
	if !impacted:
		if is_instance_valid(target):
			allow_outofbound=true
			var d_pos=target.position-position
			var aim=d_pos.normalized()
			radius+=log(d_pos.length())*delta/500
			dir=lerp(dir,aim,min(0.1,radius))
		else:
			#target=util.get_closest_target("enemy",self)
			#allow_outofbound=false
			pass
