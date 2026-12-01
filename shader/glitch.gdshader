shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture, repeat_disable, filter_nearest;
uniform float intensity : hint_range(0.0, 1.0) = 0.0;
uniform float corner_strength : hint_range(0.0, 1.0) = 0.0;
uniform float corner_size : hint_range(0.0, 1.0) = 0.45;
uniform float block_size = 24.0;
uniform float aberration = 0.01;

float rand(vec2 co) {
	return fract(sin(dot(co, vec2(12.9898, 78.233))) * 43758.5453);
}

void fragment() {
	vec2 uv = SCREEN_UV;
	float t = floor(TIME * 15.0);

	// Mask pojok: 0 di tengah dan di tengah sisi, 1 tepat di pojok
	vec2 c = abs(uv - 0.5) * 2.0;
	float mask = smoothstep(corner_size, 1.0, c.x * c.y);

	// Kedip halus supaya pojok terasa "hidup"
	float flicker = 0.6 + 0.4 * rand(vec2(floor(TIME * 8.0), 7.0));

	// Kekuatan efektif: glitch global atau glitch pojok, mana yang lebih besar
	float local = max(intensity, mask * corner_strength * flicker);

	float row = floor(uv.y * block_size);
	float n = rand(vec2(row, t));
	float glitch_on = step(1.0 - local * 0.6, n);
	uv.x += (rand(vec2(row, t + 1.0)) - 0.5) * 0.3 * local * glitch_on;

	float ab = aberration * local;
	float cr = texture(screen_tex, uv + vec2(ab, 0.0)).r;
	float cg = texture(screen_tex, uv).g;
	float cb = texture(screen_tex, uv - vec2(ab, 0.0)).b;
	COLOR = vec4(cr, cg, cb, 1.0);
}
