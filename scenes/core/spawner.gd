extends Area2D


var player = preload("res://scenes/player/player.tscn")
var enemy= preload("res://scenes/enemies/enemy_drill.tscn")
var enemy2=preload("res://scenes/enemies/enemy_basic.tscn")
var a_inst=Array()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("ready")
	util.spawn(player,get_viewport_rect().size/2,self)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for en_inst in a_inst:
		if not is_instance_valid(en_inst):
			var idx=a_inst.find(en_inst)
			a_inst.pop_at(idx)
	if a_inst.size()<4:
		var e_i=util.spawn(random._pick([enemy,enemy2]),random._random_vector(1)*get_viewport_rect().size,self)
		a_inst.append(e_i)
