shader_type canvas_item;

uniform bool has[10];

void fragment() {
	vec2 uv = UV*3.;
	vec2 iuv = floor(uv);
	int idx = 3*int(iuv.y)+int(iuv.x)+1;
	COLOR.a *= step(0.5 ,float(has[idx]));
}
