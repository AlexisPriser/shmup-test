extends Node

class_name random

static var rng=RandomNumberGenerator.new()

static func _random_vector(range):
	rng.randomize()
	return Vector2(rng.randf(),rng.randf())*range
	
static func _random_deg():
	return rng.randf()*360

static func _random_rad():
	return deg_to_rad(_random_deg())
	
static func _rand_range(r1=0,r2=1):
	
	return rng.randf_range(r1,r2)
	
static func _pick(choices:Array):
	var pick=floor(rng.randf()*choices.size())
	return choices[pick]
