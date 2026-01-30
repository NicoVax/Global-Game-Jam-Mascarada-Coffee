shader_type canvas_item;

uniform float blur_size : hint_range(0.0, 5.0) = 1.5;

void fragment() {
    vec2 uv = UV;
    vec2 px = TEXTURE_PIXEL_SIZE * blur_size;

    vec4 color = vec4(0.0);

    color += texture(TEXTURE, uv + vec2(-px.x, -px.y));
    color += texture(TEXTURE, uv + vec2( 0.0,  -px.y));
    color += texture(TEXTURE, uv + vec2( px.x, -px.y));
    color += texture(TEXTURE, uv + vec2(-px.x,  0.0));
    color += texture(TEXTURE, uv);
    color += texture(TEXTURE, uv + vec2( px.x,  0.0));
    color += texture(TEXTURE, uv + vec2(-px.x,  px.y));
    color += texture(TEXTURE, uv + vec2( 0.0,   px.y));
    color += texture(TEXTURE, uv + vec2( px.x,  px.y));

    COLOR = color / 9.0;
}
