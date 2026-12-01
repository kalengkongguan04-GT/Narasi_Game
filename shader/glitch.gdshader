shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture, repeat_disable, filter_nearest;
uniform float intensity : hint_range(0.0, 1.0) = 0.0;
uniform float block_size = 24.0;
uniform float aberration = 0.01;

float rand(vec2 co) {
	return fract(sin(dot(co, vec2(12.9898, 78.233))) * 43758.5453);
}

void fragment() {
	vec2 uv = SCREEN_UV;
	float t = floor(TIME * 15.0);
	float row = floor(uv.y * block_size);
	float n = rand(vec2(row, t));
	float glitch_on = step(1.0 - intensity * 0.6, n);
	uv.x += (rand(vec2(row, t + 1.0)) - 0.5) * 0.3 * intensity * glitch_on;
	float ab = aberration * intensity;
	float cr = texture(screen_tex, uv + vec2(ab, 0.0)).r;
	float cg = texture(screen_tex, uv).g;
	float cb = texture(screen_tex, uv - vec2(ab, 0.0)).b;
	COLOR = vec4(cr, cg, cb, 1.0);
}
