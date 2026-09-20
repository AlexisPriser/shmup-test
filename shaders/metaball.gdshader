shader_type canvas_item;

void fragment() {
	// Called for every pixel the material is visible on.
	vec4 tx=texture(TEXTURE, UV);
	float a = texture(TEXTURE, UV).a;
	tx.a=a>0.7?1.0:0.0;
	COLOR.a=COLOR.a>0.7?1.0:0.0;
	//COLOR = vec4(tx.r, tx.g, tx.b, tx.a);
}
