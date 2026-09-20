shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;

void fragment() {
	vec4 tx=textureLod(screen_texture, SCREEN_UV, 0.0);
	float a = tx.a;
	float avg= (tx.r+tx.b+tx.g)/3.0;
	tx.a=tx.a>0.7?1.0:0.0;
	tx.r=avg;
	tx.g=avg;
	tx.b=avg;
	//tx.a=0.5;
	COLOR=tx;
	COLOR.a=COLOR.a>0.7?1.0:0.0;
	//COLOR.a=COLOR.a>0.7?1.0:0.0;
    //COLOR = textureLod(screen_texture, SCREEN_UV, 0.0);
}
