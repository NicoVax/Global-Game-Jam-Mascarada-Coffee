shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture;

uniform float intensity : hint_range(0.8, 1.2, 0.01) = 1.05;
uniform float saturation : hint_range(0.8, 1.3, 0.01) = 1.1;

void fragment() {
	vec4 tex = texture(screen_tex, SCREEN_UV);
	vec3 col = tex.rgb;

	// Intensidad
	col *= intensity;

	// Saturación
	float gray = dot(col, vec3(0.299, 0.587, 0.114));
	col = mix(vec3(gray), col, saturation);

	COLOR = vec4(col, tex.a);
}
