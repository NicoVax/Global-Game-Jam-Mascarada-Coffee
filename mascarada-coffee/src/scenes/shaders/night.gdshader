shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture;

uniform vec3 night_color : source_color = vec3(0.35, 0.45, 0.75);
uniform float intensity : hint_range(0.2, 0.7, 0.01) = 0.45;
uniform float desaturation : hint_range(0.0, 1.0, 0.01) = 0.45;

void fragment() {
	vec4 tex = texture(screen_tex, SCREEN_UV);
	vec3 col = tex.rgb;

	// Tinte frío
	col *= night_color;

	// Oscurecimiento
	col *= intensity;

	// Desaturación
	float gray = dot(col, vec3(0.299, 0.587, 0.114));
	col = mix(col, vec3(gray), desaturation);

	COLOR = vec4(col, tex.a);
}
