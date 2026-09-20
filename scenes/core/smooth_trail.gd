extends Line2D

var queue:Array
@export var max_length: int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var pos=get_parent().position
	queue.push_front(pos)
	
	if queue.size()>max_length:
		queue.pop_back()
	
	clear_points()
	
	for point in queue:
		add_point(point)
	
	pass
