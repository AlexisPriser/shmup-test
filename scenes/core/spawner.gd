extends Area2D


var player = preload("res://scenes/player/player.tscn")
var enemy= preload("res://scenes/enemies/enemy_drill.tscn")

var en_inst=null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("ready")
	util.spawn(player,get_viewport_rect().size/2,self)
	
	util.spawn(enemy,get_viewport_rect().size/2,self)
	en_inst=get_tree().get_nodes_in_group("enemy")[0]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not is_instance_valid(en_inst):
		en_inst=util.spawn(enemy,random._random_vector(1)*get_viewport_rect().size,self)
	pass
