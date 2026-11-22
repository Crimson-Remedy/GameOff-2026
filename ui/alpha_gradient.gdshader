shader_type canvas_item;

uniform float start: hint_range(0.0, 1.0) = 0.0;
uniform float end: hint_range(0.0, 1.0) = 1.0;

void fragment() {
	vec4 col = texture(TEXTURE, UV);
	col.a *= smoothstep(start, end, UV.x);
	COLOR = col;
}
