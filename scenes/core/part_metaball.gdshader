shader_type particles;

void start() {
	// Called when a particle is spawned.
}

void process() {
	VELOCITY.x=100.0;
	float a=COLOR.a;
	COLOR.a=a>0.7?1.0:0.0;
	// Called every frame on existing particles (according to the Fixed FPS property).
}
