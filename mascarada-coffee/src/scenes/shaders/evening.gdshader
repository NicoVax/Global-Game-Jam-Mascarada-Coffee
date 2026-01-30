shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture;

uniform vec3 warm_color : source_color = vec3(1.0, 0.75, 0.55);
uniform float intensity : hint_range(0.5, 1.0, 0.01) = 0.85;
uniform float saturation : hint_range(0.7, 1.1, 0.01) = 0.95;

void fragment() {
	vec4 tex = texture(screen_tex, SCREEN_UV);
	vec3 col = tex.rgb;

	// Tinte cálido
	col *= warm_color;

	// Intensidad
	col *= intensity;

	// Saturación leve
	float gray = dot(col, vec3(0.299, 0.587, 0.114));
	col = mix(vec3(gray), col, saturation);

	COLOR = vec4(col, tex.a);
}
