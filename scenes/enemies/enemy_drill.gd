extends EnemyParent


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	lock_on_target=false;
	super()
	pass # Replace with function body.

func _attack()->void:
	super()
	lock_on_target=true;

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	super(delta)
	pass
