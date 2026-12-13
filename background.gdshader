shader_type canvas_item;

uniform sampler2D noise;

void vertex() {
	VERTEX.x += sin(0.9 * TIME + log(0.5 * TIME)) + (texture(noise, UV).r * 5.0);
	VERTEX.y += sin(1.1 * TIME - log(0.62 * TIME)) * 2.0;
}

void fragment() {
	COLOR.rgb = texture(TEXTURE, vec2(UV.x + sin(0.9 * TIME + log(0.5 * TIME)) / (50.0 * texture(noise, UV).r) / 3.0, UV.y + sin(1.1 * TIME - log(0.62 * TIME)) / (50.0 * texture(noise, UV).r) / 3.0)).rbg;
	float pink_distance = distance(vec3(198.0 / 255.0, 57.0 / 255.0, 157.0 / 255.0), COLOR.rgb);
	float purple_distance = distance(vec3(74.0 / 255.0, 36.0 / 255.0, 128.0 / 255.0), COLOR.rgb);
	COLOR.rgba = vec4(74.0 / 255.0, 36.0 / 255.0, 128.0 / 255.0, 0.6) * float(purple_distance < pink_distance) + vec4(198.0 / 255.0, 57.0 / 255.0, 157.0 / 255.0, 1.0) * float(pink_distance < purple_distance);
}
